/// Tema de la pantalla de arranque según la época festiva. Lo decide el servidor (`temaArranque` de
/// GET /api/public/app/version, a partir de los periodos festivos de todo el club); la app no decide fechas.
enum TemaArranque {
  navidad('NAVIDAD'),
  anoNuevo('ANO_NUEVO'),
  reyes('REYES'),
  pascua('PASCUA'),
  hogueras('HOGUERAS'),
  verano('VERANO'),
  diaComunitat('DIA_COMUNITAT'),
  morosCristianos('MOROS_CRISTIANS'),
  cancerMama('CANCER_MAMA'),

  /// Sin tema: el arranque de siempre.
  ninguno('');

  const TemaArranque(this.valor);

  /// El valor tal cual lo manda el servidor ("NAVIDAD"…); vacío en [ninguno].
  final String valor;

  /// Los nueve temas con adornos, en el orden del desplegable del panel.
  static List<TemaArranque> get conAdornos => [
    for (final t in values)
      if (t != ninguno) t,
  ];

  /// Un valor desconocido, nulo o que no es texto (un backend antiguo, un tema nuevo) cuenta como [ninguno].
  static TemaArranque desdeServidor(Object? valor) {
    if (valor is! String) return ninguno;

    final limpio = valor.trim().toUpperCase();

    for (final t in conAdornos) {
      if (t.valor == limpio) return t;
    }

    return ninguno;
  }
}
