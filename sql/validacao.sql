-- Byte Eleitoral | SQL Server
-- Consultas de referência a executar após conferir o esquema importado.
-- Recorte: São Paulo, eleição de 2018. Nenhuma consulta altera dados.

SELECT
    NR_TURNO,
    COUNT_BIG(*) AS total_linhas,
    COUNT_BIG(CASE WHEN NR_ZONA IS NULL THEN 1 END) AS zona_nula,
    COUNT_BIG(CASE WHEN QT_APTOS IS NULL THEN 1 END) AS aptos_nulos,
    COUNT_BIG(CASE WHEN QT_COMPARECIMENTO IS NULL THEN 1 END) AS comparecimento_nulo,
    COUNT_BIG(CASE WHEN QT_ABSTENCAO IS NULL THEN 1 END) AS abstencao_nula
FROM dbo.Staging_Comparecimento_2018
WHERE ANO_ELEICAO = 2018 AND SG_UF = 'SP'
GROUP BY NR_TURNO
ORDER BY NR_TURNO;

-- Conferir registros incompatíveis antes de calcular indicadores.
SELECT TOP (100)
    NR_TURNO, CD_MUNICIPIO, NR_ZONA,
    QT_APTOS, QT_COMPARECIMENTO, QT_ABSTENCAO
FROM dbo.Staging_Comparecimento_2018
WHERE ANO_ELEICAO = 2018 AND SG_UF = 'SP'
  AND QT_APTOS IS NOT NULL AND QT_COMPARECIMENTO IS NOT NULL
  AND QT_ABSTENCAO IS NOT NULL
  AND (
      QT_APTOS < 0 OR QT_COMPARECIMENTO < 0 OR QT_ABSTENCAO < 0
      OR CONVERT(bigint, QT_COMPARECIMENTO) + QT_ABSTENCAO <> QT_APTOS
  )
ORDER BY NR_TURNO, CD_MUNICIPIO, NR_ZONA;

-- Comparação por turno; calcular a taxa sobre as somas, não sobre médias de taxas.
-- Linhas incompletas devem ser investigadas antes de usar esse resultado.
SELECT
    NR_TURNO,
    SUM(CONVERT(bigint, QT_APTOS)) AS aptos,
    SUM(CONVERT(bigint, QT_ABSTENCAO)) AS abstencoes,
    CONVERT(decimal(19, 6), SUM(CONVERT(bigint, QT_ABSTENCAO)))
        / NULLIF(SUM(CONVERT(bigint, QT_APTOS)), 0) AS taxa_abstencao
FROM dbo.Staging_Comparecimento_2018
WHERE ANO_ELEICAO = 2018 AND SG_UF = 'SP'
  AND QT_APTOS IS NOT NULL AND QT_ABSTENCAO IS NOT NULL
GROUP BY NR_TURNO
ORDER BY NR_TURNO;
