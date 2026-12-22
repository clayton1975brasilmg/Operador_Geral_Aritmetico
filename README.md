# OGA: Operador Geral Aritmético

**Autor:** Clayton Ramos Pereira

> **English summary.** OGA is a family of arithmetic operations $M(b,n)$ linked by logarithms: addition ($n=0$), multiplication ($n=1$) and $\log_b(b^x+b^y)$ ($n=-1$), for real $b>0$, $b\neq 1$, and integer $n$. The project studies domains, neutral elements, inverses, change of base and negative levels, including bases between 0 and 1. It also introduces the Marta complex numbers, designed to preserve information when operating with infinities. A book (in Portuguese) and a paper (in English) are in preparation. Not peer reviewed.

## A pergunta

O logaritmo transforma multiplicação em adição. O que ele faz com a própria adição? É possível obter $\log_b(x+y)$ só a partir de $\log_b x$ e $\log_b y$?

É possível, desde que a base entre na operação:

```math
\log_b(x+y) = \log_b(x)\; M(b,-1)\; \log_b(y), \qquad u\; M(b,-1)\; w = \log_b(b^u + b^w)
```

## Definição

Para $b>0$ real, $b\neq 1$, e $n$ inteiro, o nível 0 é a adição, e cada nível se liga ao anterior pelo logaritmo:

```math
x\; M(b,0)\; y = x+y, \qquad \log_b\left(b^x\; M(b,n)\; b^y\right) = x\; M(b,n-1)\; y
```

| Nível | $x\ M(b,n)\ y$ | Neutro nos reais |
|:---:|:---|:---:|
| 3 | $b^{b^{(\log_b\log_b x)(\log_b\log_b y)}}$ | $b^b$ |
| 2 | $b^{(\log_b x)(\log_b y)}$ | $b$ |
| 1 | $x\cdot y$ | 1 |
| 0 | $x+y$ | 0 |
| −1 | $\log_b(b^x+b^y)$ | não há |
| −2 | $\log_b\log_b(b^{b^x}+b^{b^y})$ | não há |

O nível −1 chama-se **Operação Marta**. Os operandos precisam estar no domínio de cada nível. Com $0<b<1$, do nível −2 para baixo, a operação pode não existir nos reais.

### Exemplo em Python

```python
from math import log, sqrt

def M(b, n, x, y):
    """Calcula x M(b,n) y nos reais. Dá ValueError fora do domínio."""
    sobe = lambda t: b ** t
    desce = lambda t: log(t) / log(b)
    antes, depois = (desce, sobe) if n >= 0 else (sobe, desce)
    for _ in range(abs(n)):
        x, y = antes(x), antes(y)
    s = x + y
    for _ in range(abs(n)):
        s = depois(s)
    return s

print(M(2, 1, 3, 5))          # aprox. 15: multiplicação
print(M(2, 2, 4, 16))         # aprox. 256
print(M(10, -1, 2, 2))        # aprox. 2,30103: log10(100 + 100)
print(M(sqrt(2), -3, 2, 2))   # aprox. 4: na base √2, isso vale em todo nível
```

## Principais resultados

Os resultados abaixo têm demonstração escrita nos textos do livro, ainda sem revisão por pares. Não os encontramos na literatura consultada, e a busca continua.

- **Bases entre 0 e 1.** Em cada nível negativo existe algum par real admissível se, e só se, $b\leq 1/16$. O par pode mudar de um nível para outro.
- **Mudança de base.** Nos níveis $n\geq 3$ e $n\leq -1$, o resultado em uma base não basta para obter o resultado em outra.
- **Invariância.** Se quatro níveis consecutivos dão o mesmo valor para o mesmo par real, então $x=y=2$, $b=\sqrt 2$ e o valor é 4.
- **Limite quando** $n\to-\infty$, **com** $b>1$. É o maior operando, se $b>e^{1/e}$. Se $1<b\leq e^{1/e}$, é o maior entre os operandos e o maior ponto fixo real de $b^t$.

## Complexos de Marta

Nos reais, os níveis negativos não têm elemento neutro. Com quatro infinitos acrescentados aos complexos ($+\infty$, $-\infty$, $+i\infty$ e $-i\infty$), há neutro exato para os operandos reais só até o nível −2, se $b>1$, ou −3, se $0<b<1$.

Os Complexos de Marta foram criados para conservar a informação que a absorção pelos infinitos destrói. Cada objeto guarda juntas a forma retangular e a forma polar, com o número de voltas. Quando tudo é finito, a média das duas formas é o próprio número:

```math
z = \frac{(a+c\,i) + r(\cos\Theta + i\,\mathrm{sen}\,\Theta)}{2}
```

Essa parte é uma construção em andamento. Ainda não há, por exemplo, uma topologia definida.

## Estrutura do repositório

```text
.
├── README.md
├── paper/
│   ├── OGA.pdf           artigo para o arXiv, em inglês
│   ├── OGA.md            o mesmo texto em Markdown
│   ├── OGA.tex           fonte em LaTeX
│   └── references.bib    bibliografia
├── lean/
│   └── OGA.lean          formalização em Lean 4
└── tools/
    └── tex2md.py         gera a versão em Markdown do artigo
```

O livro, em português, ainda não está neste repositório. O plano dele é o seguinte:

| Parte do livro | Seções | Assunto |
|:---:|:---|:---|
| I | S01 e S02 | A pergunta e os antecedentes |
| II | S03 e S04 | Definição de $M(b,n)$ e os primeiros níveis |
| III | S05 a S08 | Logaritmório, Potenciório e domínios |
| IV | S09 a S15 | Teoria geral para $n\geq 0$ |
| V | S16 a S20 | Níveis negativos nos reais |
| VI | S21 a S28 | Complexos estendidos e Complexos de Marta |
| VII | S29 | Conclusão e problemas em aberto |

## Estado do projeto

- **Livro:** todas as seções têm uma primeira redação, em revisão pelo autor.
- **Artigo:** em preparação. As seções 1 e 2 estão escritas em inglês. As seções 3 a 11 têm só o título e o plano, e as demonstrações dos resultados principais ainda não estão no artigo.
- **Lean 4:** formalização parcial, para um par abstrato de exponencial e logaritmo. Cobre as iterações, a existência e a unicidade da família $M(b,n)$ e os níveis −1, 1 e 2. O caso real, que precisa da Mathlib, ainda não foi compilado.
- **Uso de IA:** parte dos textos e das demonstrações foi redigida com assistência de inteligência artificial e está em revisão pelo autor.

## Como compilar

- **Artigo:** `cd paper && latexmk -pdf OGA.tex`
- **Lean:** `lean lean/OGA.lean`, com Lean 4.15.0, sem a Mathlib

## Antecedentes

Não se reivindica originalidade para a família $M(b,n)$ nem para as suas propriedades básicas. A recorrência com base $e$ está em Bennett e Carroll, e Heiber estuda a família para toda base $b>1$. O autor chegou a esses resultados de forma independente.

- A. A. Bennett, *Note on an operation of the third grade*, Annals of Mathematics 17 (2), 1915, 74–75
- M. L. Carroll, *The natural chain of binary arithmetic operations and generalized derivatives*, [arXiv:math/0112050](https://arxiv.org/abs/math/0112050), 2001
- J. D. Jaramillo, *Hyperoperations in exponential fields*, [arXiv:2012.04093](https://arxiv.org/abs/2012.04093), 2020
- U. Heiber, *Operative representation of quasi-arithmetic means, complex branch structure, and covariant commutator defects in iterated logarithmic operation hierarchies*, [arXiv:2611.27510](https://arxiv.org/abs/2611.27510), 2026
- U. Heiber, *Multi-step distributivity in iterated logarithmic operation hierarchies*, [arXiv:2612.06038](https://arxiv.org/abs/2612.06038), 2026
- U. Heiber, *Complex idempotence, branch associators, and hypercomplex extensions of iterated logarithmic operation hierarchies*, [arXiv:2612.12951](https://arxiv.org/abs/2612.12951), 2026

## Como citar

> PEREIRA, Clayton Ramos. *OGA: Operador Geral Aritmético*. Repositório no GitHub, 2026.

## Licença

A definir.

## Dedicatória

A letra M do operador homenageia Marta, mãe do autor.
