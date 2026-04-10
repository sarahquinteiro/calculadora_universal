import 'dart:math';

/// Tipo base para uma função da calculadora.
/// Recebe uma lista de parâmetros [double] e retorna um [double].
typedef FuncaoCalculadora = double Function(List<double> params);

/// Calculadora Universal extensível via dicionário de funções.
class CalculadoraUniversal {
  final Map<String, FuncaoCalculadora> _funcoes = {};

  CalculadoraUniversal() {
    _registrarFuncoesBasicas();
  }

  // ─── Registro ────────────────────────────────────────────────────────────────

  /// Registra uma nova função com o [nome] e a [funcao] fornecidos.
  /// Permite sobrescrever funções existentes.
  void registrar(String nome, FuncaoCalculadora funcao) {
    _funcoes[nome.toLowerCase()] = funcao;
  }

  /// Retorna os nomes de todas as funções registradas (ordenados).
  List<String> get funcoesDisponiveis =>
      _funcoes.keys.toList()..sort();

  // ─── Execução ────────────────────────────────────────────────────────────────

  /// Executa a função identificada por [nome] com os [params] fornecidos.
  /// Lança [ArgumentError] se a função não existir.
  double calcular(String nome, List<double> params) {
    final fn = _funcoes[nome.toLowerCase()];
    if (fn == null) {
      throw ArgumentError('Função "$nome" não encontrada. '
          'Disponíveis: ${funcoesDisponiveis.join(', ')}');
    }
    return fn(params);
  }

  // ─── Funções Básicas ─────────────────────────────────────────────────────────

  void _registrarFuncoesBasicas() {
    // Aritmética
    registrar('soma', (p) {
      _validarMinimo(p, 2, 'soma');
      return p.reduce((a, b) => a + b);
    });

    registrar('subtracao', (p) {
      _validarExato(p, 2, 'subtracao');
      return p[0] - p[1];
    });

    registrar('multiplicacao', (p) {
      _validarMinimo(p, 2, 'multiplicacao');
      return p.reduce((a, b) => a * b);
    });

    registrar('divisao', (p) {
      _validarExato(p, 2, 'divisao');
      if (p[1] == 0) throw ArgumentError('Divisão por zero não permitida.');
      return p[0] / p[1];
    });

    registrar('potencia', (p) {
      _validarExato(p, 2, 'potencia');
      return pow(p[0], p[1]).toDouble();
    });

    registrar('raiz_quadrada', (p) {
      _validarExato(p, 1, 'raiz_quadrada');
      if (p[0] < 0) throw ArgumentError('Raiz quadrada de número negativo.');
      return sqrt(p[0]);
    });

    registrar('modulo', (p) {
      _validarExato(p, 2, 'modulo');
      if (p[1] == 0) throw ArgumentError('Módulo por zero não permitido.');
      return p[0] % p[1];
    });

    registrar('media', (p) {
      _validarMinimo(p, 1, 'media');
      return p.reduce((a, b) => a + b) / p.length;
    });

    registrar('maximo', (p) {
      _validarMinimo(p, 1, 'maximo');
      return p.reduce((a, b) => a > b ? a : b);
    });

    registrar('minimo', (p) {
      _validarMinimo(p, 1, 'minimo');
      return p.reduce((a, b) => a < b ? a : b);
    });

    registrar('valor_absoluto', (p) {
      _validarExato(p, 1, 'valor_absoluto');
      return p[0].abs();
    });

    // Trigonometria (radianos)
    registrar('seno', (p) {
      _validarExato(p, 1, 'seno');
      return sin(p[0]);
    });

    registrar('cosseno', (p) {
      _validarExato(p, 1, 'cosseno');
      return cos(p[0]);
    });

    registrar('tangente', (p) {
      _validarExato(p, 1, 'tangente');
      return tan(p[0]);
    });

    // Logaritmos
    registrar('log_natural', (p) {
      _validarExato(p, 1, 'log_natural');
      if (p[0] <= 0) throw ArgumentError('Logaritmo de número não positivo.');
      return log(p[0]);
    });

    registrar('log10', (p) {
      _validarExato(p, 1, 'log10');
      if (p[0] <= 0) throw ArgumentError('Logaritmo de número não positivo.');
      return log(p[0]) / ln10;
    });
  }

  // ─── Helpers ─────────────────────────────────────────────────────────────────

  void _validarExato(List<double> params, int n, String nome) {
    if (params.length != n) {
      throw ArgumentError(
          '"$nome" requer exatamente $n parâmetro(s), '
          'recebeu ${params.length}.');
    }
  }

  void _validarMinimo(List<double> params, int n, String nome) {
    if (params.length < n) {
      throw ArgumentError(
          '"$nome" requer pelo menos $n parâmetro(s), '
          'recebeu ${params.length}.');
    }
  }
}
