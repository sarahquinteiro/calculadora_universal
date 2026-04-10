import 'dart:io';
import 'dart:math';
import 'package:calculadora_universal/calculadora_universal.dart';

// ─── Cores ANSI ──────────────────────────────────────────────────────────────
const _reset = '\x1B[0m';
const _bold = '\x1B[1m';
const _cyan = '\x1B[36m';
const _green = '\x1B[32m';
const _yellow = '\x1B[33m';
const _red = '\x1B[31m';
const _dim = '\x1B[2m';

void main() {
  final calc = CalculadoraUniversal();

  // Registrar função personalizada de exemplo: fatorial
  calc.registrar('fatorial', (params) {
    if (params.length != 1) throw ArgumentError('"fatorial" requer 1 parâmetro.');
    final n = params[0].toInt();
    if (n < 0) throw ArgumentError('Fatorial não definido para negativos.');
    var resultado = 1;
    for (var i = 2; i <= n; i++) {
      resultado *= i;
    }
    return resultado.toDouble();
  });

  // Registrar conversão graus → radianos
  calc.registrar('graus_para_rad', (p) {
    if (p.length != 1) throw ArgumentError('"graus_para_rad" requer 1 parâmetro.');
    return p[0] * (pi / 180);
  });

  _exibirBanner();

  while (true) {
    _exibirMenu();
    final opcao = _lerLinha('Escolha uma opção');

    switch (opcao.trim()) {
      case '1':
        _menuCalculadoraUniversal(calc);
      case '2':
        _menuCalculadoraRaizes();
      case '3':
        _listarFuncoes(calc);
      case '4':
        _registrarFuncaoCustom(calc);
      case '0':
        _println('\n${_dim}Encerrando... Até mais!$_reset\n');
        exit(0);
      default:
        _println('${_red}Opção inválida.$_reset');
    }
  }
}

// ─── Menus ───────────────────────────────────────────────────────────────────

void _exibirBanner() {
  _println('''
$_cyan$_bold
╔══════════════════════════════════════════════╗
║       CALCULADORA UNIVERSAL  v1.0.0          ║
║   Calculadora extensível + Equações          ║
╚══════════════════════════════════════════════╝
$_reset''');
}

void _exibirMenu() {
  _println('''
${_bold}MENU PRINCIPAL$_reset
  ${_cyan}1$_reset → Calculadora Universal
  ${_cyan}2$_reset → Calculadora de Raízes
  ${_cyan}3$_reset → Listar funções disponíveis
  ${_cyan}4$_reset → Registrar função personalizada (demo)
  ${_cyan}0$_reset → Sair
''');
}

// ─── Calculadora Universal ────────────────────────────────────────────────────

void _menuCalculadoraUniversal(CalculadoraUniversal calc) {
  _println('\n${_bold}── CALCULADORA UNIVERSAL ──$_reset');
  _println('${_dim}Exemplo: soma  2 3 4   |  potencia 2 10   |  seno 1.5708$_reset\n');

  final funcao = _lerLinha('Função');
  if (funcao.isEmpty) return;

  final rawParams = _lerLinha('Parâmetros (separados por espaço)');
  final params = rawParams
      .trim()
      .split(RegExp(r'\s+'))
      .where((s) => s.isNotEmpty)
      .map((s) {
        final v = double.tryParse(s);
        if (v == null) throw FormatException('Parâmetro inválido: "$s"');
        return v;
      })
      .toList();

  try {
    final resultado = calc.calcular(funcao.trim(), params);
    _println('\n${_green}Resultado → $resultado$_reset\n');
  } on ArgumentError catch (e) {
    _println('\n${_red}Erro: ${e.message}$_reset\n');
  } on FormatException catch (e) {
    _println('\n${_red}Erro: ${e.message}$_reset\n');
  }
}

// ─── Calculadora de Raízes ────────────────────────────────────────────────────

void _menuCalculadoraRaizes() {
  _println('\n${_bold}── CALCULADORA DE RAÍZES ──$_reset');
  _println('''${_dim}Forneça os coeficientes:
  • 2 valores  →  1º grau: bx + c = 0
  • 3 valores  →  2º grau: ax² + bx + c = 0$_reset
''');

  final raw = _lerLinha('Coeficientes (separados por espaço)');
  final tokens = raw.trim().split(RegExp(r'\s+')).where((s) => s.isNotEmpty).toList();

  List<double> params;
  try {
    params = tokens.map((s) {
      final v = double.tryParse(s);
      if (v == null) throw FormatException('Valor inválido: "$s"');
      return v;
    }).toList();
  } on FormatException catch (e) {
    _println('\n${_red}Erro: ${e.message}$_reset\n');
    return;
  }

  try {
    final resultado = CalculadoraRaizes.calcular(params);
    _println('\n${_green}${resultado.toString()}$_reset\n');
  } on ArgumentError catch (e) {
    _println('\n${_red}Erro: ${e.message}$_reset\n');
  }
}

// ─── Listar Funções ────────────────────────────────────────────────────────────

void _listarFuncoes(CalculadoraUniversal calc) {
  _println('\n${_bold}── FUNÇÕES DISPONÍVEIS ──$_reset');
  final lista = calc.funcoesDisponiveis;
  for (final nome in lista) {
    _println('  ${_yellow}•$_reset $nome');
  }
  _println('');
}

// ─── Registrar Função Custom (demo interativo) ────────────────────────────────

void _registrarFuncaoCustom(CalculadoraUniversal calc) {
  _println('\n${_bold}── REGISTRAR FUNÇÃO PERSONALIZADA ──$_reset');
  _println('${_dim}Demo: registre uma das opções abaixo.$_reset\n');
  _println('  ${_cyan}1$_reset → fatorial(n)  — já registrada como demonstração');
  _println('  ${_cyan}2$_reset → graus_para_rad(graus) — já registrada como demonstração');
  _println('  ${_cyan}3$_reset → dobro(n) — registrar agora');
  _println('');

  final op = _lerLinha('Opção');
  if (op == '3') {
    calc.registrar('dobro', (p) {
      if (p.length != 1) throw ArgumentError('"dobro" requer 1 parâmetro.');
      return p[0] * 2;
    });
    _println('${_green}Função "dobro" registrada com sucesso!$_reset\n');
    _println('${_dim}Teste: vá em Calculadora Universal → dobro → 7$_reset\n');
  } else {
    _println('${_yellow}As funções fatorial e graus_para_rad já estão disponíveis.'
        ' Teste-as na opção 1.$_reset\n');
  }
}

// ─── Utilidades ───────────────────────────────────────────────────────────────

String _lerLinha(String prompt) {
  stdout.write('$_cyan$prompt$_reset: ');
  return stdin.readLineSync() ?? '';
}

void _println(String msg) => stdout.writeln(msg);
