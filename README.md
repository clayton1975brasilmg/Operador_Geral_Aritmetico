# OGA: Operador Geral Aritmético

**Autor:** Clayton Ramos Pereira

**DOI:** [10.5281/zenodo.25547356](https://doi.org/10.5281/zenodo.25547356)

> **English summary.** OGA is a family of arithmetic operations $M(b,n)$ linked by logarithms: addition ($n=0$), multiplication ($n=1$) and $\log_b(b^x+b^y)$ ($n=-1$), for real $b>0$, $b\neq 1$, and integer $n$. The project studies domains, neutral elements, inverses, change of base and negative levels, including bases between 0 and 1. It also introduces the Marta complex numbers, designed to preserve information when operating with infinities. The numbered results of the paper are formalized in Lean 4 with Mathlib (680 theorems, no `sorry`, no additional axioms), with the exceptions listed below. The paper is in English, and a book in Portuguese is in preparation. Not peer reviewed.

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
    """Calcula x M(b,n) y nos reais, em ponto flutuante."""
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

Este exemplo é só uma calculadora, e não decide o domínio. Fora do domínio, ele costuma dar `ValueError`. Mas as exponenciais iteradas crescem depressa, e a conta também pode parar por falta de capacidade numérica: `M(2.0, -2, 10, 10)` dá `OverflowError`, embora o valor exista e seja $\log_2 1025\approx 10{,}0014$. Perto das bordas do domínio, o arredondamento também pode enganar.

## Principais resultados

Os resultados abaixo estão demonstrados no artigo e verificados em Lean. Ainda não passaram por revisão por pares. Não os encontramos na literatura consultada, e a busca continua.

- **A. Mudança de base.** Nos níveis 0 e 1 o resultado não depende da base. No nível 2, com as duas bases do mesmo lado de 1, uma potência leva um resultado ao outro. Em todos os outros níveis, o resultado em uma base não basta para obter o resultado em outra, em nenhum conjunto aberto de pares.
- **B. Mesmo valor em quatro níveis.** Se quatro níveis consecutivos dão o mesmo valor para o mesmo par real, então $x=y=2$, $b=\sqrt 2$ e o valor é 4.
- **C. Limite quando** $n\to-\infty$, **com** $b>1$. É o maior operando, se $b>e^{1/e}$. Se $1<b\leq e^{1/e}$, é o maior entre os operandos e o maior ponto fixo real de $b^t$.
- **D. Bases entre 0 e 1.** Todo nível negativo tem algum par real admissível se, e só se, $b\leq 1/16$. O par pode mudar de um nível para outro. Um só par serve para todos os níveis negativos se, e só se, $x=y=p$, com $b^p=p$, e $b\leq c^{1/c}\approx 0{,}0468$, em que $c^c=2c$ e $0<c<1$.
- **E. Elemento neutro.** Nos complexos estendidos há neutro exato para os operandos reais só até o nível −2, se $b>1$, ou −3, se $0<b<1$.

## Complexos de Marta

Nos reais, os níveis negativos não têm elemento neutro. Nos complexos estendidos, que são os pontos $a+c\,i$ com $a$ e $c$ em $[-\infty,+\infty]$, ele existe só até o nível −2 ou −3. O que se perde abaixo daí é sempre um ângulo.

Os Complexos de Marta foram criados para conservar essa informação. Cada objeto guarda juntas a forma retangular e a forma polar, com o número de voltas, e os dados são hiper-reais. Quando tudo é finito, a média das duas formas é o próprio número:

```math
z = \frac{(a+c\,i) + r(\cos\Theta + i\,\mathrm{sen}\,\Theta)}{2}
```

Neles há três respostas para a pergunta do neutro nos níveis negativos:

- **Neutro exato:** para nos mesmos níveis, −2 ou −3.
- **Neutro infinitesimal:** existe em todo nível negativo, e devolve cada operando real a menos de um infinitesimal.
- **Neutro em camadas:** existe em todo nível negativo e devolve cada operando real exatamente, se o logaritmo também guarda o objeto de que foi tirado.

Ainda não há uma topologia definida para esse conjunto.

## Verificação em Lean

O arquivo `lean/OGA.lean` tem **680 teoremas**, contando os auxiliares. Foi compilado em 23 de dezembro de 2026 com Lean 4.33.0 e Mathlib v4.33.0, sem erros. O registro dessa execução, feita do zero, está em `lean/registro/`. Não contém `sorry` e não declara axiomas próprios. Usa só os três axiomas padrão do Lean: `propext`, `Quot.sound` e `Classical.choice`.

Todos os teoremas, proposições, lemas e corolários numerados do artigo estão no arquivo, com estas ressalvas:

- Não está provado em Lean que as funções $\Psi_\alpha$ e $\Psi_\beta$ da seção 8 são analíticas.
- Os valores decimais, as tabelas, a figura, quase todos os exemplos numéricos e algumas observações do texto não estão no arquivo.
- Na seção 10, a verificação vale para dois modelos dos Complexos de Marta: um com dados reais e outro com hiper-reais, construídos como ultrapotência de $\mathbb{R}$. Com hiper-reais foi verificada uma parte dos resultados, indicada na tabela. O fim da seção 10 do artigo descreve os limites dos modelos.

A verificação registrada cobre a convenção axial para parcelas reais positivas. A extensão às negativas, a passagem do nível −1 ao nível 0 e o exemplo finito com origens arbitrárias não foram verificados nessa execução.

O Lean confere as demonstrações. Que as definições e os enunciados do arquivo sejam os do artigo é algo que se confere lendo, e a tabela abaixo serve para isso.

### Tabela de correspondência

Os números são os do artigo. Os nomes ficam no espaço de nomes `OGA.LogCore`. Alguns resultados estão provados num quadro abstrato, para um par qualquer de exponencial e logaritmo (`ExpLog`), e `realBase` mostra que $b^x$ e $\log_b x$ formam um par desses. Os que começam por `ExpLog.` são desse quadro.

| Definição do artigo | Em Lean |
|:---|:---|
| Família M(b,n) (2.1) | `IsFamily`; nos reais, `RealM` |
| P(b,n) e L(b,n) (3.1) | `Pr`, `cL` |
| D(b,n) e D(b,∞) (3.21) | `Dn`, `Dinf` |
| Operação inversa W(b,n) (5.4) | `opW` |
| Operação estendida (equação da seção 5) | `opE` |
| Complexos estendidos (9.1 e 9.2) | `Point`, `extM` |
| Objetos ordinários (10.1) | `Marta.Obj` |
| Complexos de Marta (10.4) | `Marta.MC`; com hiper-reais, `Marta.Star Marta.MC` |
| Números em camadas (10.18) | `Marta.Lay`; com hiper-reais, `Marta.HLay` |

<details>
<summary><b>Seção 1. Introdução</b></summary>

| Artigo | Assunto | Teoremas em Lean |
|:---|:---|:---|
| Teorema 1.1 | não há operação única para duas bases | `real_no_common_operation` |
| Proposição 1.2 | logaritmo de uma soma | `real_log_of_sum` |
| Teorema A | mudança de base | `real_conversion_zero_one`, `real_conversion_two`, `real_no_conversion`, `real_same_value_pairs` |
| Teorema B | mesmo valor em quatro níveis seguidos | `real_four_levels`, `real_two_two` |
| Teorema C | limite quando n → −∞, com b > 1 | `real_limit_large`, `real_limit_small`, `exists_largest_fixed` |
| Teorema D (i) | limiar 1/16 | `real_threshold` |
| Teorema D (ii) | um só par para todos os níveis negativos | `real_same_pair`, `fixed_exists_unique`, `critical_exists_unique` |
| Teorema E | neutros nos complexos estendidos | `ext_neutral_exists_of_one_lt`, `ext_neutral_exists_of_lt_one` |

</details>

<details>
<summary><b>Seção 2. O operador M(b,n)</b></summary>

| Artigo | Assunto | Teoremas em Lean |
|:---|:---|:---|
| Teorema 2.4 | existência e unicidade da família | `real_family`, `ExpLog.M_isFamily`, `ExpLog.family_unique` |
| Proposição 2.5 | níveis −2 a 3 | `real_level_neg_two`, `real_level_neg_one`, `real_level_one`, `real_level_two`, `real_level_three`, `second_domains` |
| Proposição 2.7 | nível 2 e a potência ordinária | `symmetric_power` |

</details>

<details>
<summary><b>Seção 3. Logaritmo e exponencial iterados</b></summary>

| Artigo | Assunto | Teoremas em Lean |
|:---|:---|:---|
| Teorema 3.3 | inversão | `ExpLog.L_iff_P`, `ExpLog.L_domain` |
| Proposição 3.4 | encaixe dos domínios | `domain_succ`, `domain_nested`, `domain_strict_witness`, `ExpLog.domain_diff` |
| Teorema 3.5 | domínios D(b,n) | `domains` |
| Corolário 3.6 | ordem dos números I(b,n) | `order_of_I` |
| Proposição 3.8 | derivadas e monotonia | `Pr_deriv`, `cL_deriv`, `even_strictMono`, `odd_strictAnti` |
| Corolário 3.9 | limites nas pontas | `Pr_limits` |
| Proposição 3.10 | velocidade de aproximação | `Pr_speed` |
| Proposição 3.11 | convexidade e inflexão | `Pr_convex`, `Pr_inflection`, `inflection_height` |
| Teoremas 3.13 e 3.14 | composição de ordens inteiras | `path_domain`, `path_value` |
| Corolário 3.16 | troca da ordem | `reorder`, `total_perm` |
| Lema 3.17 | ciclo de ordem dois | `cycle_iff`, `cycle_formulas`, `cycle_of_ratio`, `cycle_ratio_anti` |
| Corolário 3.18 | pontos fixos de E² | `fixed_second` |
| Teorema 3.19 | comportamento das iteradas | `iterates_limits`, `fixed_points` |
| Proposição 3.20 | convergência lenta | `slow_convergence` |
| Lema 3.22 | limites dos extremos | `ends_limits` |
| Teorema 3.23 | o conjunto D(b,∞) | `Dinf_table` |
| Corolário 3.24 | invariância de D(b,∞) | `Dinf_invariant`, `domInf_invariant`, `domInf_maximal` |
| Corolário 3.25 | convergência uniforme | `uniform_iff` |
| Proposição 3.27 | ordem máxima e log* | `order_and_logstar` |

</details>

<details>
<summary><b>Seção 4. Fórmula geral e leis algébricas</b></summary>

| Artigo | Assunto | Teoremas em Lean |
|:---|:---|:---|
| Teorema 4.1 | fórmula geral | `ExpLog.general_formula` |
| Corolário 4.2 | domínios | `opM_spec`, `real_neg_iff`, `real_neg_exists`, `real_neg_exists_of_one_lt`, `not_total` |
| Corolário 4.3 | forma de produto | `ExpLog.product_form` |
| Teorema 4.6 | descida de k níveis | `ExpLog.descent` |
| Corolário 4.8 | a Operação Marta em todo nível n ≥ 0 | `marta_everywhere` |
| Teorema 4.9 | leis algébricas | `real_comm`, `real_assoc`, `real_cancel`, `laws_monotone`, `real_idempotent` |
| Teorema 4.10 | estrutura de grupo | `group_structure` |
| Teorema 4.11 | distributividade | `real_distrib` |
| Teorema 4.13 | não há grupo comum a dois níveis | `no_common_group` |
| Observação 4.14 | leis dos níveis negativos | `neg_assoc`, `neg_distrib`, `neg_distrib_one_side` |

</details>

<details>
<summary><b>Seção 5. Neutro, inverso e absorvente</b></summary>

| Artigo | Assunto | Teoremas em Lean |
|:---|:---|:---|
| Teorema 5.1 | escada dos neutros | `ExpLog.neutral`, `ExpLog.neutral_unique`, `ExpLog.neutral_succ`, `ExpLog.neutral_distinct` |
| Proposição 5.3 | sem neutro real nos níveis negativos | `ExpLog.no_neutral_neg` |
| Teorema 5.5 | operação inversa W(b,n) | `inverse_all_levels`, `inverse_neg`, `opW_spec` |
| Corolário 5.6 | recorrência de W | `opW_succ` |
| Proposição 5.7 | leis de W | `opW_laws` |
| Corolário 5.8 | elementos inversos | `invV_laws` |
| Proposição 5.9 | raiz e logaritmo | `root_and_log` |
| Proposição 5.10 | sem absorvente no domínio natural | `ExpLog.no_absorbing` |
| Teorema 5.11 | elemento absorvente | `absorbing_iff`, `ExpLog.ext_extends` |
| Teorema 5.12 | estrutura de corpo | `field_structure` |
| Corolário 5.13 | consequências do corpo | `field_laws` |

</details>

<details>
<summary><b>Seção 6. Mudança de base</b></summary>

| Artigo | Assunto | Teoremas em Lean |
|:---|:---|:---|
| Proposição 6.1 | conversão no nível 2 | `real_conversion_two` |
| Lema 6.2 | a função de transição é afim | `affine_of_sum` |
| Teoremas 6.4 e 6.5 | sem conversão nos níveis n ≥ 3 e n ≤ −1 | `real_no_conversion`, `no_affine_high`, `no_affine_low` |
| Teorema 6.7 | guardar a soma das coordenadas | `keep_sum`, `keep_sum_pair`, `keep_sum_value` |
| Corolário 6.8 | nível 3 com duas bases | `level_three_formula`, `level_three_two_bases` |
| Proposição 6.9 | nível −1 com duas bases | `level_neg_one_two_bases` |
| Proposição 6.10 | níveis 4 e −2: duas bases podem não bastar | `level_four_two_bases_fail`, `level_neg_two_two_bases_fail` |

</details>

<details>
<summary><b>Seção 7. Nível −1 e os níveis abaixo dele, com b > 1</b></summary>

| Artigo | Assunto | Teoremas em Lean |
|:---|:---|:---|
| Proposição 7.1 | leis da Operação Marta | `marta_laws`, `marta_reflection`, `level_neg_one_scale` |
| Proposição 7.2 | acréscimo sobre o máximo | `increment`, `increment_lt_one`, `inc_bounds` |
| Corolário 7.3 | limites na base | `base_limits` |
| Proposição 7.4 | parte inteira no nível −1 | `integer_part_two`, `integer_part_many` |
| Proposição 7.5 | N operandos iguais | `invariance_all_levels`, `invariance_iff`, `invariance_three_levels` |
| Proposição 7.6 | mesmo valor nos níveis 0, 1 e 2 | `three_levels` |
| Proposição 7.8 | valores nos níveis −k | `low_values_bound`, `low_values_range` |
| Proposição 7.9 | acréscimo no nível −k | `Del_spec`, `Del_limits`, `Del_bound`, `low_increment` |
| Proposição 7.10 | parte inteira nos níveis −k | `integer_part_low` |

</details>

<details>
<summary><b>Seção 8. Níveis negativos, com 0 < b < 1</b></summary>

| Artigo | Assunto | Teoremas em Lean |
|:---|:---|:---|
| Proposição 8.1 | critério de existência de pares | `admissible_iff`, `none_below` |
| Proposição 8.2 | primeiros níveis | `first_levels` |
| Teorema 8.3 | limiar 1/16 | `real_threshold` |
| Exemplo 8.4 | a base 1/16 com 1/4 e 1/2 | `sixteenth_example` |
| Corolário 8.6 | N operandos | `threshold_many` |
| Teorema 8.8 | intervalos de bases | `admissible_intervals`, `last_level` |
| Teorema 8.9 | um só par para todos os níveis | `real_same_pair` |
| Proposição 8.10 | bases menores que 1/16 | `forget_below` |
| Lema 8.11 | as funções de Koenigs | `psiA_spec`, `psiB_spec`, `psi_deriv`, `psi_range` |
| Teorema 8.12 | níveis profundos na base 1/16 | `deep_limit`, `deep_none`, `deep_above`, `deep_critical` |
| Corolário 8.13 | níveis ímpares | `deep_odd` |
| Proposição 8.14 | rapidez com que o último nível desce | `last_level_growth` |

</details>

<details>
<summary><b>Seção 9. Complexos estendidos</b></summary>

| Artigo | Assunto | Teoremas em Lean |
|:---|:---|:---|
| Proposição 9.3 | inversão | `cP_of_LT`, `LT_cP_iff`, `exists_LT_cP` |
| Lema 9.4 | neutro e raiz | `neutral_at_iff_root` |
| Teorema 9.5 | tabela de todos os neutros | `ext_neutral_table_of_one_lt`, `ext_neutral_table_of_lt_one` |
| Corolário 9.6 | reta estendida | `line_neutral_of_one_lt`, `line_neutral_of_lt_one`, `line_absorbing_of_one_lt`, `line_absorbing_of_lt_one` |
| Proposição 9.7 | degraus diferentes | `ladder_injective` |
| Teorema 9.8 | quatro absorventes | `four_absorbing` |
| Teorema 9.9 | neutros aproximados | `approximate_neutral` |
| Proposição 9.10 | opostos | `opposite`, `opposite_level_one` |
| Teorema 9.11 | valores complexos | `complex_value_exists_iff`, `complex_value_real_iff`, `complex_value_with_turns` |
| Teorema 9.12 | operandos complexos | `complex_operands`, `complex_operands_exist` |

</details>

<details>
<summary><b>Seção 10. Complexos de Marta</b></summary>

Os nomes desta seção começam por `Marta.`. A coluna do meio usa números reais no lugar dos hiper-reais. A última usa os hiper-reais, como ultrapotência de ℝ.

| Artigo | Assunto | Com dados reais | Com dados hiper-reais |
|:---|:---|:---|:---|
| Proposição 10.2 | o que determina um objeto | `exists_unique_polar`, `exists_unique_val`, `whole_ext` | `star_obj_unique` |
| Proposição 10.7 | inversão com voltas | `expT_logT_val`, `expT_logT_iff`, `inversion_with_turns` | `hexpT_hlogT_val`, `hexpT_hlogT_iff`, `hinversion_with_turns` |
| Proposição 10.8 | nível 1 | `mul1_spec` | — |
| Teorema 10.9 | corpo dos níveis 1 e 2 | `whole_field` | `hwhole_field` |
| Proposição 10.10 | que níveis veem as voltas | `rect_addM_ord`, `mul1_congr`, `mul2_sees_turns`, `opM_congr` | — |
| Teorema 10.11 | sem ângulo contínuo para a soma | `no_continuous_angle` | — |
| Teorema 10.12 | sem anel com voltas que se somam | `no_ring_with_turn` | — |
| Proposição 10.13 | o conjunto S | `Grp.S_eq_of_perm`, `Grp.S_nonempty`, `Grp.S_unique` | — |
| Proposição 10.14 | valor para todos os operandos reais | `real_values_total` | — |
| Lema 10.15 | neutro exato e zero | `exactNeutral_iff_zero` | — |
| Teorema 10.16 | neutros exatos | `exactNeutral_iff`, `exactNeutral_exists_of_one_lt`, `exactNeutral_exists_of_lt_one` | `hexact_table_of_one_lt`, `hexact_table_of_lt_one` |
| Teorema 10.17 | neutros infinitesimais | — | `infinitesimal_neutral` |
| Proposição 10.19 | inversão em camadas | `iterExpL_iterLogS`, `logS_whole`, `layered_real_value` | `iterhExpL_iterhLogS`, `hlogS_whole`, `hlayered_real_value` |
| Teorema 10.21 | neutros em camadas | `layered_neutral`, `Istar_neutral`, `expL_Istar`, `Istar_idempotent`, `Istar_eq`, `Istar_layer_of_one_lt`, `Istar_layer_of_lt_one`, `Istar_injective` | `hlayered_neutral`, `hIstar_neutral`, `hIstar_ladder`, `hIstar_idempotent`, `hIstar_eq` |
| Teorema 10.22 | associatividade e opostos em camadas | `layered_assoc`, `opposite_layered` | `hlayered_assoc`, `hopposite_layered` |
| Corolário 10.23 | o neutro de um nível absorve no nível acima | `Istar_absorbing` | `hIstar_absorbing` |

</details>

<details>
<summary><b>Seção 11. Conclusão</b></summary>

| Artigo | Assunto | Teoremas em Lean |
|:---|:---|:---|
| Proposição 11.1 | o par (2,2) com base complexa | `complex_two_two`, `complex_two_bases` |
| Texto da seção 11 | o nível 1 é a multiplicação em toda base complexa | `cVal_one` |
| Texto da seção 11 | sem raiz iterada contínua de bˣ, com 0 < b < 1 | `no_half_iterate` |

</details>

### Como conferir

A pasta `lean/` é um projeto do Lake com as versões fixas: `lean-toolchain` fixa o Lean 4.33.0, e `lake-manifest.json`, o commit da Mathlib v4.33.0 e o de cada dependência. Com o [elan](https://github.com/leanprover/elan) instalado:

```bash
cd lean
lake exe cache get
lake build
lake env lean Audit.lean
```

O segundo comando baixa a Mathlib já compilada. Sem ele, o terceiro compila da fonte as partes necessárias, o que levou cerca de uma hora em dois núcleos. Se `lake build` terminar com `Build completed successfully`, todas as demonstrações foram aceitas. Os avisos (`warning`) são de estilo e de nomes obsoletos.

`Audit.lean` lista os axiomas usados por cada teorema e dá erro se algum usar mais do que os três axiomas padrão. Ele conta 699 teoremas: os 680 do arquivo e 19 criados pelo próprio Lean a partir das estruturas e de uma instância.

## Estrutura do repositório

```text
.
├── README.md
├── CHANGELOG.md
├── CITATION.cff
├── paper/
│   ├── OGA.pdf                artigo, em inglês
│   ├── OGA.md                 o mesmo texto em Markdown
│   ├── OGA.tex                fonte em LaTeX, seções 1 a 4
│   ├── sec05.tex a sec11.tex  seções 5 a 11
│   ├── OGA.bbl                bibliografia já processada
│   ├── domains.pdf            Figura 1 (domains.png, para o Markdown)
│   └── references.bib         bibliografia
├── lean/
│   ├── OGA.lean               formalização em Lean 4
│   ├── Audit.lean             lista os axiomas de cada teorema
│   ├── lean-toolchain         versão do Lean
│   ├── lakefile.toml          projeto do Lake, com a versão da Mathlib
│   ├── lake-manifest.json     commits da Mathlib e das dependências
│   └── registro/              execução de 23/12/2026: saída completa e axiomas
└── tools/
    ├── tex2md.py              gera a versão em Markdown do artigo
    └── figure_domains.py      desenha a Figura 1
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
- **Artigo:** as onze seções estão escritas em inglês, com as demonstrações. O autor concluiu a revisão final em 23 de dezembro de 2026. O artigo ainda não passou por revisão por pares.
- **Lean 4:** resultados numerados do artigo verificados, com as ressalvas acima.
- **Uso de IA:** parte dos textos, das demonstrações e do arquivo Lean foi redigida com assistência de inteligência artificial. O autor assume a responsabilidade pelo conteúdo.

## Como compilar o artigo

```bash
cd paper && latexmk -pdf OGA.tex
```

## Antecedentes

Não se reivindica originalidade para a família $M(b,n)$ nem para as suas propriedades básicas. A recorrência com base $e$ está em Bennett e Carroll, e Heiber estuda a família para toda base $b>1$. O autor chegou a esses resultados de forma independente.

- A. A. Bennett, *Note on an operation of the third grade*, Annals of Mathematics 17 (2), 1915, 74–75
- M. L. Carroll, *The natural chain of binary arithmetic operations and generalized derivatives*, [arXiv:math/0112050](https://arxiv.org/abs/math/0112050), 2001
- J. D. Jaramillo, *Hyperoperations in exponential fields*, [arXiv:2012.04093](https://arxiv.org/abs/2012.04093), 2020
- U. Heiber, *Operative representation of quasi-arithmetic means, complex branch structure, and covariant commutator defects in iterated logarithmic operation hierarchies*, [arXiv:2611.27510](https://arxiv.org/abs/2611.27510), 2026
- U. Heiber, *Multi-step distributivity in iterated logarithmic operation hierarchies*, [arXiv:2612.06038](https://arxiv.org/abs/2612.06038), 2026
- U. Heiber, *Complex idempotence, branch associators, and hypercomplex extensions of iterated logarithmic operation hierarchies*, [arXiv:2612.12951](https://arxiv.org/abs/2612.12951), 2026

## Como citar

> PEREIRA, Clayton Ramos. *The General Arithmetic Operator M(b,n): commutative operations at every integer level and for every positive real base*. Versão 12. Zenodo, 2026. https://doi.org/10.5281/zenodo.25547356

## Licença

Copyright © 2026 Clayton Ramos Pereira. Todos os direitos reservados.

## Dedicatória

A letra M do operador homenageia Marta, mãe do autor.
