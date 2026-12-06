# Byte Eleitoral · São Paulo, 2018

Projeto acadêmico em equipe sobre **comparecimento, abstenção e perfil do eleitorado paulista** nas eleições de 2018. O trabalho combina tratamento em SQL Server, modelagem dimensional e indicadores em Power BI.

## As perguntas do painel

- Em quais municípios o volume de abstenções foi maior? E onde a **taxa** foi maior?
- Como a abstenção variou entre os turnos e os graus de escolaridade?
- Qual a participação do voto facultativo no total de eleitores aptos?

## Explore o projeto

| Material | O que você encontra |
| :--- | :--- |
| [Estudo de caso](https://kaua-lykaios.github.io/Kaua-Lykaios/byte-eleitoral/) | Contexto, decisões de análise e limites da versão inicial. |
| [Modelo dimensional](docs/modelagem.md) | Tabelas fato, dimensões compartilhadas e grão de cada base. |
| [Consultas SQL de validação](sql/validacao.sql) | Conferências de recorte, valores ausentes e consistência de contagens. |
| [Medidas DAX de referência](power-bi/medidas-dax.md) | Taxa de abstenção, comparação por turno e voto facultativo. |

## Fonte e reprodução

A base é a de [Comparecimento e Abstenção 2018 do TSE](https://dadosabertos.tse.jus.br/dataset/comparecimento-e-abstencao-2018). Para reproduzir as consultas, importe os arquivos no SQL Server, padronize os tipos e confira os nomes de tabelas e colunas antes de executar os exemplos. No Power BI, mantenha o recorte de **São Paulo / 2018** e escolha explicitamente o turno ao comparar totais.

O repositório documenta a versão inicial. As consultas e medidas são **referências para revisão**, não foram testadas contra o modelo editável. O arquivo `.pbix` e os arquivos brutos não estão incluídos. Totais preliminares do painel não são apresentados como resultados oficiais.
