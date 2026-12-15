import 'package:material_ui/material_ui.dart';

import '../../../core/utils/imagenes_comunicacion.dart';
import '../../../core/widget/club_app_bar_title.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../teams/services/team_services.dart';
import '../models/destinatario_comunicacion_model.dart';
import '../models/perfil_app.dart';
import '../services/comunicacion_service.dart';
import '../services/perfil_service.dart';

/// A quién puede dirigirse una comunicación. Los tres modos son
/// excluyentes entre sí: un mensaje va a categorías, a equipos o a
/// una única persona en privado, nunca a una mezcla de los tres.
enum _ModoDestinatario { equipos, categorias, privado }

class ComunicacionFormPage extends StatefulWidget {
  /// Cómo se eligen y se reducen las imágenes; los tests ponen los suyos.
  final SelectorImagenes selector;
  final ProcesadorImagenes procesador;

  const ComunicacionFormPage({
    super.key,
    this.selector = const SelectorImagenesSistema(),
    this.procesador = const ProcesadorImagenesSistema(),
  });

  @override
  State<ComunicacionFormPage> createState() => _ComunicacionFormPageState();
}

class _ComunicacionFormPageState extends State<ComunicacionFormPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _tituloController = TextEditingController();

  final TextEditingController _contenidoController = TextEditingController();

  final TextEditingController _buscadorDestinatariosController =
      TextEditingController();

  final TeamService _teamService = TeamService();

  PerfilApp? _perfil;

  List<PerfilEquipo> _equiposDisponibles = [];
  List<String> _categoriasDisponibles = [];
  List<DestinatarioComunicacionModel> _destinatariosDisponibles = [];

  _ModoDestinatario? _modoSeleccionado;

  final Set<int> _equiposSeleccionados = {};
  final Set<String> _categoriasSeleccionadas = {};
  int? _destinatarioSeleccionado;

  /// Las imágenes que se adjuntan (solo en equipos y categorías), en el orden en que se enviarán. Solo en memoria.
  final List<ImagenAdjunta> _imagenes = [];
  bool _preparandoImagenes = false;

  static const int _maxImagenes = 3;

  bool _cargando = true;
  bool _guardando = false;
  String? _error;

  String _busquedaDestinatarios = '';

  ColorScheme get _colors => Theme.of(context).colorScheme;
  AppLocalizations get _t => AppLocalizations.of(context);

  bool get _esEntrenador => _perfil?.tieneRol('ENTRENADOR') ?? false;

  bool get _esCoordinador => _perfil?.tieneRol('COORDINADOR') ?? false;

  bool get _esAdmin => _perfil?.tieneRol('ADMIN_APP') ?? false;

  bool get _puedeSeleccionarCategorias => _esCoordinador || _esAdmin;

  bool get _puedeSeleccionarEquipos =>
      (_esEntrenador || _esCoordinador || _esAdmin) &&
      _equiposDisponibles.isNotEmpty;

  bool get _puedeSeleccionarPrivado => _destinatariosDisponibles.isNotEmpty;

  /// Las imágenes solo van en las comunicaciones a equipos o categorías.
  bool get _admiteImagenes =>
      _modoSeleccionado == _ModoDestinatario.equipos ||
      _modoSeleccionado == _ModoDestinatario.categorias;

  bool get _llevaImagenes => _admiteImagenes && _imagenes.isNotEmpty;

  List<DestinatarioComunicacionModel> get _destinatariosFiltrados {
    final texto = _busquedaDestinatarios.trim().toLowerCase();

    if (texto.isEmpty) {
      return _destinatariosDisponibles;
    }

    return _destinatariosDisponibles.where((destinatario) {
      final nombre = destinatario.nombreCompleto.toLowerCase();

      final rol = destinatario.rol.toLowerCase();

      return nombre.contains(texto) || rol.contains(texto);
    }).toList();
  }

  @override
  void initState() {
    super.initState();

    _buscadorDestinatariosController.addListener(
      _actualizarBusquedaDestinatarios,
    );

    _cargarDatos();
  }

  @override
  void dispose() {
    _tituloController.dispose();
    _contenidoController.dispose();
    _buscadorDestinatariosController.dispose();

    super.dispose();
  }

  void _actualizarBusquedaDestinatarios() {
    if (!mounted) return;

    setState(() {
      _busquedaDestinatarios = _buscadorDestinatariosController.text;
    });
  }

  Future<void> _cargarDatos() async {
    try {
      final perfil = await PerfilService.obtenerPerfil();

      final destinatarios =
          await ComunicacionService.obtenerDestinatariosDirectos();

      List<PerfilEquipo> equipos;

      if (_esRolGlobal(perfil)) {
        final todosLosEquipos = await _teamService.obtenerEquipos();

        equipos = todosLosEquipos
            .map(
              (equipo) => PerfilEquipo(
                id: equipo.id,
                nombre: equipo.nombre,
                categoria: equipo.categoria,
                grupo: equipo.grupo,
                deporte: equipo.deporte,
              ),
            )
            .toList();
      } else {
        equipos = perfil.equipos;
      }

      /*
       * Las categorías se generan siguiendo el orden de los
       * equipos, en lugar de ordenarlas alfabéticamente.
       *
       * De esta forma, si los equipos vienen ordenados:
       *
       * Infantil
       * Cadete
       * Juvenil
       *
       * las categorías mantendrán ese mismo orden.
       */
      final categorias = <String>[];
      final categoriasVistas = <String>{};

      for (final equipo in equipos) {
        final categoria = equipo.categoria?.trim();

        if (categoria != null &&
            categoria.isNotEmpty &&
            categoriasVistas.add(categoria)) {
          categorias.add(categoria);
        }
      }

      if (!mounted) return;

      setState(() {
        _perfil = perfil;
        _equiposDisponibles = equipos;
        _categoriasDisponibles = categorias;
        _destinatariosDisponibles = destinatarios;
        _cargando = false;
        _error = null;

        // Los getters ya reflejan el perfil y las listas recién
        // asignadas arriba, así que reutilizamos exactamente la misma
        // lógica que decide qué modos se muestran en el selector.
        _modoSeleccionado = _modoPorDefecto(
          equipos: _puedeSeleccionarEquipos,
          categorias: _puedeSeleccionarCategorias,
          privado: _puedeSeleccionarPrivado,
        );
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = e.toString().replaceFirst('Exception: ', '');
        _cargando = false;
      });
    }
  }

  /// El modo por defecto es el primero disponible, priorizando
  /// equipos (el caso más habitual: avisar al propio equipo) y
  /// dejando privado como última opción.
  _ModoDestinatario? _modoPorDefecto({
    required bool equipos,
    required bool categorias,
    required bool privado,
  }) {
    if (equipos) return _ModoDestinatario.equipos;
    if (categorias) return _ModoDestinatario.categorias;
    if (privado) return _ModoDestinatario.privado;
    return null;
  }

  bool _esRolGlobal(PerfilApp perfil) {
    return perfil.tieneRol('COORDINADOR') || perfil.tieneRol('ADMIN_APP');
  }

  void _cambiarModo(_ModoDestinatario modo) {
    if (_modoSeleccionado == modo) return;

    setState(() {
      _modoSeleccionado = modo;

      // Al cambiar de modo se descarta la selección anterior: un
      // mensaje solo puede ir a un tipo de destinatario.
      _equiposSeleccionados.clear();
      _categoriasSeleccionadas.clear();
      _destinatarioSeleccionado = null;
    });
  }

  Future<void> _anadirImagenes() async {
    if (_guardando || _preparandoImagenes || _imagenes.length >= _maxImagenes) {
      return;
    }

    final elegidas = await widget.selector.elegir();

    if (!mounted || elegidas.isEmpty) return;

    setState(() => _preparandoImagenes = true);

    // Los avisos de todas las que no valen, en un solo mensaje
    final avisos = <String>[];

    try {
      for (final fichero in elegidas) {
        if (_imagenes.length >= _maxImagenes) break;

        try {
          final imagen = await widget.procesador.preparar(fichero);

          if (!mounted) return;

          setState(() => _imagenes.add(imagen));
        } on ImagenNoLegibleException {
          avisos.add(_t.commImageUnreadable(fichero.nombre));
        } on ImagenDemasiadoGrandeException {
          avisos.add(_t.commImageTooLarge(fichero.nombre));
        }
      }

      if (avisos.isNotEmpty && mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(avisos.join('\n'))));
      }
    } finally {
      if (mounted) {
        setState(() => _preparandoImagenes = false);
      }
    }
  }

  void _quitarImagen(int indice) {
    if (_guardando) return;

    setState(() => _imagenes.removeAt(indice));
  }

  void _reordenarImagenes(int desde, int hasta) {
    if (_guardando) return;

    setState(() {
      _imagenes.insert(hasta, _imagenes.removeAt(desde));
    });
  }

  Future<void> _guardar() async {
    if (_guardando) return;

    if (!_formKey.currentState!.validate()) {
      return;
    }

    final modo = _modoSeleccionado;

    if (modo == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(_t.commSelectRecipientError)));

      return;
    }

    switch (modo) {
      case _ModoDestinatario.equipos:
        if (_equiposSeleccionados.isEmpty) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(_t.commSelectTeamError)));
          return;
        }
        break;

      case _ModoDestinatario.categorias:
        if (_categoriasSeleccionadas.isEmpty) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(_t.commSelectCategoryError)));
          return;
        }
        break;

      case _ModoDestinatario.privado:
        if (_destinatarioSeleccionado == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(_t.commSelectRecipientPersonError)),
          );
          return;
        }
        break;
    }

    setState(() {
      _guardando = true;
    });

    try {
      await ComunicacionService.crearComunicacion(
        titulo: modo == _ModoDestinatario.privado
            ? null
            : _tituloController.text,
        contenido: _contenidoController.text,
        equipoIds: modo == _ModoDestinatario.equipos
            ? _equiposSeleccionados.toList()
            : const [],
        categorias: modo == _ModoDestinatario.categorias
            ? _categoriasSeleccionadas.toList()
            : const [],
        destinatariosIds: modo == _ModoDestinatario.privado
            ? [_destinatarioSeleccionado!]
            : const [],
        imagenes: _llevaImagenes ? List.of(_imagenes) : const [],
      );

      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(_t.commCreatedSuccess)));

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _t.commCreateError(e.toString().replaceFirst('Exception: ', '')),
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _guardando = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: ClubAppBarTitle(titulo: _t.commNewTitle)),
      body: _construirContenido(),
    );
  }

  Widget _construirContenido() {
    if (_cargando) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null) {
      return _construirError();
    }

    return Form(
      key: _formKey,
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
              children: [
                _construirCamposTexto(),

                if (_admiteImagenes) ...[
                  const SizedBox(height: 16),

                  _construirImagenes(),
                ],

                const SizedBox(height: 24),

                _construirTituloDestinatarios(),

                const SizedBox(height: 12),

                _construirSelectorModo(),

                const SizedBox(height: 12),

                switch (_modoSeleccionado) {
                  _ModoDestinatario.equipos => _construirEquipos(),
                  _ModoDestinatario.categorias => _construirCategorias(),
                  _ModoDestinatario.privado =>
                    _construirDestinatariosDirectos(),
                  null => _construirSinModosDisponibles(),
                },
              ],
            ),
          ),

          _construirBotonGuardar(),
        ],
      ),
    );
  }

  Widget _construirCamposTexto() {
    return Card(
      margin: EdgeInsets.zero,
      color: _colors.surface,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            if (_modoSeleccionado != _ModoDestinatario.privado) ...[
              TextFormField(
                controller: _tituloController,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  labelText: _t.titleLabel,
                  hintText: _t.titleHint,
                  prefixIcon: const Icon(Icons.title_outlined),
                  border: const OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return _t.titleRequired;
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),
            ],

            TextFormField(
              controller: _contenidoController,
              textCapitalization: TextCapitalization.sentences,
              minLines: 6,
              maxLines: 10,
              decoration: InputDecoration(
                labelText: _t.messageLabel,
                hintText: _t.messageHint,
                prefixIcon: const Padding(
                  padding: EdgeInsets.only(bottom: 90),
                  child: Icon(Icons.message_outlined),
                ),
                alignLabelWithHint: true,
                border: const OutlineInputBorder(),
              ),
              validator: (value) {
                // Con imágenes se puede enviar sin texto
                if ((value == null || value.trim().isEmpty) &&
                    !_llevaImagenes) {
                  return _t.messageRequired;
                }

                return null;
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _construirImagenes() {
    final lleno = _imagenes.length >= _maxImagenes;

    return Card(
      margin: EdgeInsets.zero,
      color: _colors.surface,
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _t.commImagesTitle,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: _colors.onSurface,
              ),
            ),

            const SizedBox(height: 4),

            Text(
              _t.commImagesHint,
              style: TextStyle(color: _colors.onSurfaceVariant, fontSize: 13),
            ),

            if (_imagenes.isNotEmpty) ...[
              const SizedBox(height: 12),

              SizedBox(
                height: 96,
                child: ReorderableListView.builder(
                  key: const ValueKey('imagenes-adjuntas'),
                  scrollDirection: Axis.horizontal,
                  itemCount: _imagenes.length,
                  onReorderItem: _reordenarImagenes,
                  proxyDecorator: (child, index, animation) =>
                      Material(color: Colors.transparent, child: child),
                  itemBuilder: (context, indice) => _construirMiniatura(indice),
                ),
              ),
            ],

            const SizedBox(height: 12),

            OutlinedButton.icon(
              key: const ValueKey('anadir-imagen'),
              onPressed: lleno || _guardando || _preparandoImagenes
                  ? null
                  : _anadirImagenes,
              icon: _preparandoImagenes
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.add_photo_alternate_outlined),
              label: Text(
                _preparandoImagenes
                    ? _t.commPreparingImages
                    : lleno
                    ? _t.commMaxImages
                    : _t.commAddImage,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _construirMiniatura(int indice) {
    final imagen = _imagenes[indice];

    return Padding(
      key: ObjectKey(imagen),
      padding: const EdgeInsets.only(right: 10),
      child: SizedBox(
        width: 96,
        height: 96,
        child: Stack(
          children: [
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.memory(
                  imagen.bytes,
                  fit: BoxFit.cover,
                  cacheWidth: 200,
                  gaplessPlayback: true,
                  errorBuilder: (context, error, stack) => Container(
                    color: _colors.surfaceContainerHighest,
                    child: const Icon(Icons.broken_image_outlined),
                  ),
                ),
              ),
            ),

            Positioned(
              top: 2,
              right: 2,
              child: InkWell(
                key: ValueKey('quitar-imagen-$indice'),
                onTap: _guardando ? null : () => _quitarImagen(indice),
                child: Tooltip(
                  message: _t.commRemoveImage,
                  child: Container(
                    padding: const EdgeInsets.all(3),
                    decoration: const BoxDecoration(
                      color: Colors.black54,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.close,
                      size: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// "Marcar todas" / "Desmarcar todas" encima de una lista de casillas.
  Widget _construirMarcarTodas({
    required bool todasMarcadas,
    required VoidCallback alternar,
    required Key clave,
  }) {
    return Align(
      alignment: Alignment.centerRight,
      child: Padding(
        padding: const EdgeInsets.only(right: 8),
        child: TextButton(
          key: clave,
          onPressed: _guardando ? null : alternar,
          child: Text(todasMarcadas ? _t.commDeselectAll : _t.commSelectAll),
        ),
      ),
    );
  }

  Widget _construirTituloDestinatarios() {
    return Text(
      _t.recipientsTitle,
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: _colors.onSurface,
      ),
    );
  }

  Widget _construirSelectorModo() {
    final opciones = <ButtonSegment<_ModoDestinatario>>[
      if (_puedeSeleccionarEquipos)
        ButtonSegment(
          value: _ModoDestinatario.equipos,
          label: Text(
            _esEntrenador && !_esCoordinador && !_esAdmin
                ? _t.clubPageMyTeams
                : _t.teamsSegment,
          ),
          icon: const Icon(Icons.groups_outlined),
        ),
      if (_puedeSeleccionarCategorias)
        ButtonSegment(
          value: _ModoDestinatario.categorias,
          label: Text(_t.categoriesSegment),
          icon: const Icon(Icons.category_outlined),
        ),
      if (_puedeSeleccionarPrivado)
        ButtonSegment(
          value: _ModoDestinatario.privado,
          label: Text(_t.privateSegment),
          icon: const Icon(Icons.person_outline),
        ),
    ];

    if (opciones.isEmpty) {
      return const SizedBox.shrink();
    }

    return SizedBox(
      width: double.infinity,
      child: SegmentedButton<_ModoDestinatario>(
        segments: opciones,
        selected: _modoSeleccionado == null ? {} : {_modoSeleccionado!},
        emptySelectionAllowed: true,
        onSelectionChanged: _guardando
            ? null
            : (seleccion) {
                if (seleccion.isNotEmpty) {
                  _cambiarModo(seleccion.first);
                }
              },
      ),
    );
  }

  Widget _construirSinModosDisponibles() {
    return Card(
      margin: EdgeInsets.zero,
      color: _colors.surface,
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Text(
          _t.noRecipientsAvailable,
          style: TextStyle(color: _colors.onSurfaceVariant),
        ),
      ),
    );
  }

  Widget _construirEquipos() {
    return Card(
      margin: EdgeInsets.zero,
      color: _colors.surface,
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
            child: Text(
              _t.chooseTeamsHint,
              style: TextStyle(color: _colors.onSurfaceVariant, fontSize: 13),
            ),
          ),

          _construirMarcarTodas(
            clave: const ValueKey('marcar-todos-equipos'),
            todasMarcadas:
                _equiposDisponibles.isNotEmpty &&
                _equiposSeleccionados.length == _equiposDisponibles.length,
            alternar: () {
              setState(() {
                if (_equiposSeleccionados.length ==
                    _equiposDisponibles.length) {
                  _equiposSeleccionados.clear();
                } else {
                  _equiposSeleccionados.addAll(
                    _equiposDisponibles.map((equipo) => equipo.id),
                  );
                }
              });
            },
          ),

          ..._equiposDisponibles.map(
            (equipo) => CheckboxListTile(
              value: _equiposSeleccionados.contains(equipo.id),
              onChanged: _guardando
                  ? null
                  : (seleccionado) {
                      setState(() {
                        if (seleccionado == true) {
                          _equiposSeleccionados.add(equipo.id);
                        } else {
                          _equiposSeleccionados.remove(equipo.id);
                        }
                      });
                    },
              title: Text(
                equipo.nombre,
                style: TextStyle(
                  color: _colors.onSurface,
                  fontWeight: FontWeight.w500,
                ),
              ),
              controlAffinity: ListTileControlAffinity.leading,
              activeColor: _colors.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _construirCategorias() {
    return Card(
      margin: EdgeInsets.zero,
      color: _colors.surface,
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
            child: Text(
              _t.chooseCategoriesHint,
              style: TextStyle(color: _colors.onSurfaceVariant, fontSize: 13),
            ),
          ),

          _construirMarcarTodas(
            clave: const ValueKey('marcar-todas-categorias'),
            todasMarcadas:
                _categoriasDisponibles.isNotEmpty &&
                _categoriasSeleccionadas.length ==
                    _categoriasDisponibles.length,
            alternar: () {
              setState(() {
                if (_categoriasSeleccionadas.length ==
                    _categoriasDisponibles.length) {
                  _categoriasSeleccionadas.clear();
                } else {
                  _categoriasSeleccionadas.addAll(_categoriasDisponibles);
                }
              });
            },
          ),

          ..._categoriasDisponibles.map(
            (categoria) => CheckboxListTile(
              value: _categoriasSeleccionadas.contains(categoria),
              onChanged: _guardando
                  ? null
                  : (seleccionada) {
                      setState(() {
                        if (seleccionada == true) {
                          _categoriasSeleccionadas.add(categoria);
                        } else {
                          _categoriasSeleccionadas.remove(categoria);
                        }
                      });
                    },
              title: Text(
                categoria,
                style: TextStyle(
                  color: _colors.onSurface,
                  fontWeight: FontWeight.w500,
                ),
              ),
              controlAffinity: ListTileControlAffinity.leading,
              activeColor: _colors.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _construirDestinatariosDirectos() {
    final destinatariosFiltrados = _destinatariosFiltrados;

    return Card(
      margin: EdgeInsets.zero,
      color: _colors.surface,
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
            child: Text(
              _t.choosePrivateRecipientHint,
              style: TextStyle(color: _colors.onSurfaceVariant, fontSize: 13),
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              controller: _buscadorDestinatariosController,
              enabled: !_guardando,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: _t.searchRecipientLabel,
                hintText: _t.searchRecipientHint,
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _busquedaDestinatarios.isEmpty
                    ? null
                    : IconButton(
                        onPressed: _guardando
                            ? null
                            : () {
                                _buscadorDestinatariosController.clear();
                              },
                        icon: const Icon(Icons.clear),
                      ),
                border: const OutlineInputBorder(),
              ),
            ),
          ),

          if (destinatariosFiltrados.isEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Text(
                _t.noRecipientsFound,
                style: TextStyle(color: _colors.onSurfaceVariant),
              ),
            )
          else
            RadioGroup<int>(
              groupValue: _destinatarioSeleccionado,
              onChanged: (seleccionado) {
                if (_guardando) return;

                setState(() {
                  _destinatarioSeleccionado = seleccionado;
                });
              },
              child: Column(
                children: destinatariosFiltrados
                    .map(
                      (destinatario) => RadioListTile<int>(
                        value: destinatario.id,
                        title: Text(
                          destinatario.nombreCompleto,
                          style: TextStyle(
                            color: _colors.onSurface,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        subtitle: Text(
                          destinatario.rol,
                          style: TextStyle(color: _colors.onSurfaceVariant),
                        ),
                        controlAffinity: ListTileControlAffinity.leading,
                        activeColor: _colors.primary,
                      ),
                    )
                    .toList(),
              ),
            ),
        ],
      ),
    );
  }

  Widget _construirBotonGuardar() {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        decoration: BoxDecoration(
          color: _colors.surface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: _guardando ? null : _guardar,
            icon: _guardando
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.save_outlined),
            label: Text(
              _guardando ? _t.savingButton : _t.saveCommunicationButton,
            ),
          ),
        ),
      ),
    );
  }

  Widget _construirError() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 56, color: _colors.error),
            const SizedBox(height: 16),
            Text(
              _t.recipientsLoadError,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: _colors.onSurface,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _error!,
              textAlign: TextAlign.center,
              style: TextStyle(color: _colors.onSurfaceVariant),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  _cargando = true;
                  _error = null;
                });

                _cargarDatos();
              },
              icon: const Icon(Icons.refresh),
              label: Text(_t.retry),
            ),
          ],
        ),
      ),
    );
  }
}
