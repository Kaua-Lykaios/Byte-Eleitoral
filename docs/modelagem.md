# Modelo dimensional

O modelo documentado tem duas tabelas fato de contagens e cinco dimensões compartilhadas. Cada fato preserva o nível de detalhe da fonte.

| Fato | Grão de referência | Uso |
| :--- | :--- | :--- |
| `fato_eleitorado` | Ano, UF, município, zona e perfil. | Estoque e perfil do eleitorado. |
| `fato_comparecimento` | Ano, **turno**, UF, município, zona e perfil. | Aptos, comparecimento, abstenção e voto facultativo. |

O perfil inclui gênero, estado civil, faixa etária e escolaridade. O modelo documentado usa as seguintes dimensões:

| Dimensão | Chave de referência |
| :--- | :--- |
| Município | `CD_MUNICIPIO` |
| Escolaridade | `CD_GRAU_ESCOLARIDADE` |
| Faixa etária | `CD_FAIXA_ETARIA` |
| Gênero | `CD_GENERO` |
| Estado civil | `CD_ESTADO_CIVIL` |

## Cuidados de análise

- Conferir unicidade das chaves nas dimensões e correspondência das chaves nos fatos.
- Preservar outras quebras do arquivo original quando fizerem parte do grão.
- Manter o turno na tabela de comparecimento. Somar os aptos de dois turnos não dá o total de eleitores únicos.
- Distinguir volume de abstenções de taxa e expressar a diferença entre taxas em pontos percentuais.
