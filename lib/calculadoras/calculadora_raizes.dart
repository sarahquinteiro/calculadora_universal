import 'dart:math';

/// Representa o grau de uma equação polinomial.
enum GrauEquacao { primeiro, segundo }

/// Resultado do cálculo de raízes de uma equação.
class ResultadoRaizes {
  final GrauEquacao grau;
  final double a;
  final double b;
  final double c;
  final List<double> raizesReais;
  final bool temRaizesComplexas;
  final double? discriminante; // só para 2º grau
  final String equacaoFormatada;

  const ResultadoRaizes({
    required this.grau,
    required this.a,
    required this.b,
    required this.c,
    required this.raizesReais,
    required this.temRaizesComplexas,
    required this.equacaoFormatada,
    this.discriminante,
  });

  /// Retorna `true` quando a equação possui pelo menos uma raiz real.
  bool get temRaizes => raizesReais.isNotEmpty;

  @override
  String toString() {
    final sb = StringBuffer();
    sb.writeln('┌─ Resultado ──────────────────────────────────');
    sb.writeln('│  Equação   : $equacaoFormatada');
    sb.writeln('│  Grau      : ${grau == GrauEquacao.primeiro ? '1º grau' : '2º grau'}');

    if (discriminante != null) {
      sb.writeln('│  Δ (delta) : ${_fmt(discriminante!)}');
    }

    if (temRaizesComplexas) {
      sb.writeln('│  Raízes    : complexas (sem raiz real)');
    } else if (raizesReais.isEmpty) {
      sb.writeln('│  Raízes    : nenhuma (identidade ou contradição)');
    } else {
      for (var i = 0; i < raizesReais.length; i++) {
        sb.writeln('│  x${i + 1}        : ${_fmt(raizesReais[i])}');
      }
    }

    sb.write('└──────────────────────────────────────────────');
    return sb.toString();
  }

  static String _fmt(double v) =>
      v == v.truncateToDouble() ? v.toInt().toString() : v.toStringAsFixed(6);
}

/// Calculadora de raízes para equações de 1º e 2º grau.
///
/// Uso:
/// ```dart
/// // 2º grau: ax² + bx + c  →  calcular(a, b, c)
/// // 1º grau:        bx + c  →  calcular(b, c)   ou calcular(0, b, c)
/// ```
class CalculadoraRaizes {
  /// Calcula as raízes a partir de 2 ou 3 parâmetros.
  ///
  /// - 3 parâmetros → equação de **2º grau** (`a`, `b`, `c`)
  /// - 2 parâmetros → equação de **1º grau** (`b`, `c`)
  ///
  /// Lança [ArgumentError] para número de parâmetros inválido.
  static ResultadoRaizes calcular(List<double> params) {
    switch (params.length) {
      case 2:
        return _primeiroGrau(b: params[0], c: params[1]);
      case 3:
        // se a == 0, reduz automaticamente a 1º grau
        if (params[0] == 0) {
          return _primeiroGrau(b: params[1], c: params[2], aOriginal: 0);
        }
        return _segundoGrau(a: params[0], b: params[1], c: params[2]);
      default:
        throw ArgumentError(
            'Forneça 2 parâmetros (1º grau) ou 3 parâmetros (2º grau). '
            'Recebeu: ${params.length}.');
    }
  }

  // ─── 1º Grau: bx + c = 0 ─────────────────────────────────────────────────

  static ResultadoRaizes _primeiroGrau({
    required double b,
    required double c,
    double? aOriginal,
  }) {
    final equacao = _formatarEquacao(aOriginal ?? 0, b, c);

    if (b == 0) {
      // degenerado: apenas c = 0
      if (c == 0) {
        // 0 = 0 → identidade: infinitas soluções
        return ResultadoRaizes(
          grau: GrauEquacao.primeiro,
          a: aOriginal ?? 0,
          b: b,
          c: c,
          raizesReais: [],
          temRaizesComplexas: false,
          equacaoFormatada: equacao,
        );
      } else {
        // c ≠ 0 → contradição: sem solução
        return ResultadoRaizes(
          grau: GrauEquacao.primeiro,
          a: aOriginal ?? 0,
          b: b,
          c: c,
          raizesReais: [],
          temRaizesComplexas: false,
          equacaoFormatada: equacao,
        );
      }
    }

    final x = -c / b;
    return ResultadoRaizes(
      grau: GrauEquacao.primeiro,
      a: aOriginal ?? 0,
      b: b,
      c: c,
      raizesReais: [x],
      temRaizesComplexas: false,
      equacaoFormatada: equacao,
    );
  }

  // ─── 2º Grau: ax² + bx + c = 0 ──────────────────────────────────────────

  static ResultadoRaizes _segundoGrau({
    required double a,
    required double b,
    required double c,
  }) {
    final delta = b * b - 4 * a * c;
    final equacao = _formatarEquacao(a, b, c);

    if (delta < 0) {
      return ResultadoRaizes(
        grau: GrauEquacao.segundo,
        a: a,
        b: b,
        c: c,
        raizesReais: [],
        temRaizesComplexas: true,
        discriminante: delta,
        equacaoFormatada: equacao,
      );
    }

    if (delta == 0) {
      final x = -b / (2 * a);
      return ResultadoRaizes(
        grau: GrauEquacao.segundo,
        a: a,
        b: b,
        c: c,
        raizesReais: [x],
        temRaizesComplexas: false,
        discriminante: delta,
        equacaoFormatada: equacao,
      );
    }

    // delta > 0
    final sqrtDelta = sqrt(delta);
    final x1 = (-b + sqrtDelta) / (2 * a);
    final x2 = (-b - sqrtDelta) / (2 * a);
    return ResultadoRaizes(
      grau: GrauEquacao.segundo,
      a: a,
      b: b,
      c: c,
      raizesReais: [x1, x2],
      temRaizesComplexas: false,
      discriminante: delta,
      equacaoFormatada: equacao,
    );
  }

  // ─── Formatação ───────────────────────────────────────────────────────────

  static String _formatarEquacao(double a, double b, double c) {
    final partes = <String>[];

    String _num(double v) =>
        v == v.truncateToDouble() ? v.toInt().toString() : v.toString();

    if (a != 0) partes.add('${_num(a)}x²');
    if (b != 0) {
      final sinal = (b > 0 && partes.isNotEmpty) ? '+' : '';
      partes.add('$sinal${_num(b)}x');
    }
    if (c != 0) {
      final sinal = (c > 0 && partes.isNotEmpty) ? '+' : '';
      partes.add('$sinal${_num(c)}');
    }
    if (partes.isEmpty) partes.add('0');

    return '${partes.join(' ')} = 0';
  }
}
