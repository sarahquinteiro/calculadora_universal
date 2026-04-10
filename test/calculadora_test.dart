import 'package:test/test.dart';
import 'package:calculadora_universal/calculadora_universal.dart';

void main() {
  // ─── CalculadoraUniversal ────────────────────────────────────────────────

  group('CalculadoraUniversal', () {
    late CalculadoraUniversal calc;

    setUp(() => calc = CalculadoraUniversal());

    test('soma de múltiplos valores', () {
      expect(calc.calcular('soma', [1, 2, 3, 4]), equals(10));
    });

    test('subtracao', () {
      expect(calc.calcular('subtracao', [10, 3]), equals(7));
    });

    test('multiplicacao', () {
      expect(calc.calcular('multiplicacao', [2, 3, 4]), equals(24));
    });

    test('divisao', () {
      expect(calc.calcular('divisao', [10, 4]), equals(2.5));
    });

    test('divisao por zero lança exceção', () {
      expect(
        () => calc.calcular('divisao', [5, 0]),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('potencia', () {
      expect(calc.calcular('potencia', [2, 10]), equals(1024));
    });

    test('raiz_quadrada', () {
      expect(calc.calcular('raiz_quadrada', [25]), equals(5));
    });

    test('raiz_quadrada de negativo lança exceção', () {
      expect(
        () => calc.calcular('raiz_quadrada', [-4]),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('media', () {
      expect(calc.calcular('media', [2, 4, 6, 8]), equals(5));
    });

    test('maximo', () {
      expect(calc.calcular('maximo', [1, 9, 3, 7]), equals(9));
    });

    test('minimo', () {
      expect(calc.calcular('minimo', [4, 1, 8, 2]), equals(1));
    });

    test('modulo', () {
      expect(calc.calcular('modulo', [10, 3]), equals(1));
    });

    test('valor_absoluto', () {
      expect(calc.calcular('valor_absoluto', [-42]), equals(42));
    });

    test('função não encontrada lança ArgumentError', () {
      expect(
        () => calc.calcular('inexistente', [1]),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('registrar e executar função personalizada', () {
      calc.registrar('dobro', (p) => p[0] * 2);
      expect(calc.calcular('dobro', [7]), equals(14));
    });

    test('funcoesDisponiveis retorna lista ordenada', () {
      final lista = calc.funcoesDisponiveis;
      expect(lista, equals([...lista]..sort()));
      expect(lista.contains('soma'), isTrue);
    });

    test('nome de função é case-insensitive', () {
      expect(calc.calcular('SOMA', [3, 4]), equals(7));
      expect(calc.calcular('Soma', [3, 4]), equals(7));
    });
  });

  // ─── CalculadoraRaizes ───────────────────────────────────────────────────

  group('CalculadoraRaizes — 1º grau (bx + c = 0)', () {
    test('raiz simples: 2x + 4 = 0 → x = -2', () {
      final r = CalculadoraRaizes.calcular([2, 4]);
      expect(r.grau, GrauEquacao.primeiro);
      expect(r.raizesReais.length, 1);
      expect(r.raizesReais[0], equals(-2));
    });

    test('raiz: 3x - 9 = 0 → x = 3', () {
      final r = CalculadoraRaizes.calcular([3, -9]);
      expect(r.raizesReais[0], equals(3));
    });

    test('coeficiente b=0, c=0 → identidade (sem raízes definidas)', () {
      final r = CalculadoraRaizes.calcular([0, 0]);
      expect(r.raizesReais, isEmpty);
      expect(r.temRaizesComplexas, isFalse);
    });

    test('coeficiente b=0, c≠0 → contradição (sem solução)', () {
      final r = CalculadoraRaizes.calcular([0, 5]);
      expect(r.raizesReais, isEmpty);
    });

    test('3 params com a=0 → reduz para 1º grau', () {
      final r = CalculadoraRaizes.calcular([0, 2, -6]);
      expect(r.grau, GrauEquacao.primeiro);
      expect(r.raizesReais[0], equals(3));
    });
  });

  group('CalculadoraRaizes — 2º grau (ax² + bx + c = 0)', () {
    test('delta > 0: x² - 5x + 6 = 0 → x=3, x=2', () {
      final r = CalculadoraRaizes.calcular([1, -5, 6]);
      expect(r.grau, GrauEquacao.segundo);
      expect(r.discriminante, equals(1));
      expect(r.raizesReais.length, 2);
      expect(r.raizesReais, containsAll([3.0, 2.0]));
    });

    test('delta = 0: x² - 2x + 1 = 0 → x=1 (dupla)', () {
      final r = CalculadoraRaizes.calcular([1, -2, 1]);
      expect(r.discriminante, equals(0));
      expect(r.raizesReais.length, 1);
      expect(r.raizesReais[0], equals(1));
    });

    test('delta < 0: x² + x + 1 = 0 → complexas', () {
      final r = CalculadoraRaizes.calcular([1, 1, 1]);
      expect(r.temRaizesComplexas, isTrue);
      expect(r.raizesReais, isEmpty);
    });

    test('x² - 4 = 0 → x=2, x=-2', () {
      final r = CalculadoraRaizes.calcular([1, 0, -4]);
      expect(r.raizesReais, containsAll([2.0, -2.0]));
    });

    test('2x² + 4x + 2 = 0 → x = -1 (dupla)', () {
      final r = CalculadoraRaizes.calcular([2, 4, 2]);
      expect(r.raizesReais.length, 1);
      expect(r.raizesReais[0], closeTo(-1, 1e-9));
    });
  });

  group('CalculadoraRaizes — validação de parâmetros', () {
    test('1 parâmetro lança ArgumentError', () {
      expect(
        () => CalculadoraRaizes.calcular([5]),
        throwsA(isA<ArgumentError>()),
      );
    });

    test('4 parâmetros lança ArgumentError', () {
      expect(
        () => CalculadoraRaizes.calcular([1, 2, 3, 4]),
        throwsA(isA<ArgumentError>()),
      );
    });
  });
}
