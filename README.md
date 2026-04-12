# 🧮 Calculadora Universal

> Calculadora extensível via dicionário de funções + resolução de equações de 1º e 2º grau, construída em **Dart puro**.

---

## ✨ Funcionalidades

### 1 — Calculadora Universal
Arquitetura baseada em **dicionário de funções** (`Map<String, FuncaoCalculadora>`):

- Cada operação é uma entrada `nome → função`
- Novas funções são registradas em tempo de execução com `registrar(nome, fn)`
- Funções nativas incluídas:

| Função | Parâmetros | Descrição |
|---|---|---|
| `soma` | n ≥ 2 | Soma de todos os valores |
| `subtracao` | 2 | a − b |
| `multiplicacao` | n ≥ 2 | Produto de todos os valores |
| `divisao` | 2 | a ÷ b |
| `potencia` | 2 | aᵇ |
| `raiz_quadrada` | 1 | √a |
| `modulo` | 2 | a mod b |
| `media` | n ≥ 1 | Média aritmética |
| `maximo` | n ≥ 1 | Maior valor |
| `minimo` | n ≥ 1 | Menor valor |
| `valor_absoluto` | 1 | \|a\| |
| `seno` | 1 | sin(a) em radianos |
| `cosseno` | 1 | cos(a) em radianos |
| `tangente` | 1 | tan(a) em radianos |
| `log_natural` | 1 | ln(a) |
| `log10` | 1 | log₁₀(a) |
| `fatorial` | 1 | n! |
| `graus_para_rad` | 1 | graus × π/180 |

### 2 — Calculadora de Raízes
Resolve equações polinomiais de **1º e 2º grau**:

```
ax² + bx + c = 0   (2º grau — 3 parâmetros)
     bx + c = 0    (1º grau — 2 parâmetros)
```

- Detecta automaticamente o grau pela quantidade de coeficientes fornecidos
- Se `a = 0` com 3 parâmetros, reduz para 1º grau automaticamente
- Calcula o discriminante (Δ) para 2º grau
- Informa raízes reais, raiz dupla ou raízes complexas

---

## 🚀 Como executar

### Pré-requisitos
- [Dart SDK](https://dart.dev/get-dart) ≥ 3.0

### Instalação
```bash
git clone https://github.com/seu-usuario/calculadora_universal.git
cd calculadora_universal
dart pub get
```

### Rodar a CLI interativa
```bash
dart run bin/calculadora.dart
```

### Rodar os testes
```bash
dart test
```

---

## 🗂️ Estrutura do Projeto

```
calculadora_universal/
├── bin/
│   └── calculadora.dart          # Ponto de entrada — CLI interativa
├── lib/
│   ├── calculadora_universal.dart # Barrel export
│   └── calculadoras/
│       ├── calculadora_universal.dart  # Dicionário de funções
│       └── calculadora_raizes.dart     # Equações 1º e 2º grau
├── test/
│   └── calculadora_test.dart     # Testes unitários
├── pubspec.yaml
└── README.md
```

---

## 💡 Exemplos de Uso (API)

### Calculadora Universal

```dart
import 'package:calculadora_universal/calculadora_universal.dart';

final calc = CalculadoraUniversal();

// Funções nativas
print(calc.calcular('soma', [1, 2, 3, 4]));         // 10.0
print(calc.calcular('potencia', [2, 8]));            // 256.0
print(calc.calcular('media', [10, 20, 30]));         // 20.0

// Registrar função personalizada
calc.registrar('dobro', (params) => params[0] * 2);
print(calc.calcular('dobro', [7]));                  // 14.0

// Listar funções disponíveis
print(calc.funcoesDisponiveis);
```

### Calculadora de Raízes

```dart
import 'package:calculadora_universal/calculadora_universal.dart';

// 1º grau: 3x - 9 = 0
final r1 = CalculadoraRaizes.calcular([3, -9]);
print(r1.grau);          // GrauEquacao.primeiro
print(r1.raizesReais);   // [3.0]

// 2º grau: x² - 5x + 6 = 0
final r2 = CalculadoraRaizes.calcular([1, -5, 6]);
print(r2.discriminante); // 1.0
print(r2.raizesReais);   // [3.0, 2.0]

// Sem raízes reais: x² + x + 1 = 0
final r3 = CalculadoraRaizes.calcular([1, 1, 1]);
print(r3.temRaizesComplexas); // true
```

---

## 🧩 Extensibilidade

A Calculadora Universal é projetada para crescer. Adicione qualquer operação sem modificar o núcleo:

```dart
// Registrar função de combinação (C(n,k))
calc.registrar('combinacao', (p) {
  int fat(int n) => n <= 1 ? 1 : n * fat(n - 1);
  final n = p[0].toInt(), k = p[1].toInt();
  return (fat(n) / (fat(k) * fat(n - k))).toDouble();
});

print(calc.calcular('combinacao', [5, 2])); // 10.0
```

---

## 📄 Licença

MIT License © 2026
