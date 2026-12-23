# Registro da compilação de 23/12/2026

Execução feita do zero, sem o cache da Mathlib: as partes necessárias da Mathlib e das dependências foram compiladas da fonte. Quem executou foi o Claude (Anthropic), a pedido do autor, num ambiente Linux na nuvem. Não é uma conferência feita por terceiros.

## Ambiente

- Ubuntu 24.04.5, x86_64, 2 núcleos, 8 GB de memória
- Lean 4.33.0, commit d8b18978322de05a8f3dba51ef03cf5461676c17, da distribuição oficial no GitHub
- `lean/OGA.lean`: sha256 `100d9fe28907d911878f1e44a43e9f606f8e1fa4e18b972865de7689f0071b5f`

| Pacote | Versão pedida | Commit |
|:---|:---|:---|
| mathlib | v4.33.0 | `db584cd6d46c92f209a44c0f1c829460d327499d` |
| plausible | main | `b7eb3304aeae834b12dda98993a37f6a41f6f0bb` |
| LeanSearchClient | main | `5f4d51b81cbd3f6b32b156bfad9056621a040404` |
| importGraph | main | `16f02aa7642864af59f1ff0e384a015994db9118` |
| proofwidgets | main | `4be2e3d5087eeb272cf5a8853b8f9dd025ef5957` |
| aesop | master | `3448c0bcc5ce01b2d1546e483ec3620e32df3d0e` |
| Qq | master | `92c15be17b7caf78c2ad767ec40f89052d908d81` |
| batteries | main | `4488d40d070b9700d4d5a6aa342f0d40c31b2a2d` |
| Cli | v4.33.0 | `6130a47896ce867c6a4a55373441e59e565bad0f` |

## Comandos e resultados

| Comando | Resultado |
|:---|:---|
| `lake build OGA` | 2229 etapas, das quais 1949 módulos da Mathlib. Sem erro. Das 14h51 às 15h50 (Brasília). `OGA.lean` levou 108 segundos |
| `lake env lean Audit.lean` | sem erro. Nenhum axioma próprio, e nenhum teorema usa `sorryAx` |
| `lake env leanchecker OGA` | sem erro. As declarações de `OGA.lean` foram conferidas de novo pelo núcleo do Lean |

Os módulos do pacote ProofWidgets foram compilados um pouco antes, na mesma pasta, e por isso não aparecem em `build.log`. O comando `lake exe cache get`, recomendado no README, não foi testado nesta execução, porque o endereço do cache estava bloqueado no ambiente.

- `build.log`: saída completa de `lake build OGA`, com a data de início e a de fim em UTC. Os avisos em `OGA.lean` são de nomes obsoletos e de estilo
- `axioms.txt`: os axiomas usados por cada teorema

## Contagem

`OGA.lean` declara 680 teoremas, e todos estão em `axioms.txt`. A lista tem 699 nomes: os outros 19 foram criados pelo Lean, 18 a partir de campos de estruturas e 1 de uma instância. São usados só `propext`, `Classical.choice` e `Quot.sound`:

| Axiomas usados | Nomes |
|:---|---:|
| os três | 631 |
| `propext` e `Quot.sound` | 17 |
| só `propext` | 28 |
| nenhum | 23 |
