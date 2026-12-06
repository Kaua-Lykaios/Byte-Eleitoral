# Medidas DAX de referência

Os exemplos abaixo foram preparados a partir da documentação do projeto, **não extraídos do PBIX**. Confira nomes de colunas, filtros e o separador de argumentos do seu Power BI. Use São Paulo e 2018 como filtros do relatório.

```text
Eleitores aptos = SUM(fato_comparecimento[QT_APTOS])

Abstenções = SUM(fato_comparecimento[QT_ABSTENCAO])

Taxa de abstenção = DIVIDE([Abstenções], [Eleitores aptos])

Taxa de abstenção 1T =
    CALCULATE([Taxa de abstenção], fato_comparecimento[NR_TURNO] = 1)

Taxa de abstenção 2T =
    CALCULATE([Taxa de abstenção], fato_comparecimento[NR_TURNO] = 2)

Diferença de abstenção (p.p.) =
    VAR Taxa1 = [Taxa de abstenção 1T]
    VAR Taxa2 = [Taxa de abstenção 2T]
    RETURN IF(
        NOT ISBLANK(Taxa1) && NOT ISBLANK(Taxa2),
        (Taxa2 - Taxa1) * 100
    )

Eleitorado facultativo =
    SUM(fato_comparecimento[QT_COMPAREC_FACULTATIVO])
    + SUM(fato_comparecimento[QT_ABST_FACULTATIVO])

Percentual facultativo =
    DIVIDE([Eleitorado facultativo], [Eleitores aptos])
```

Formate as taxas e o percentual facultativo como porcentagens. A diferença entre turnos já é multiplicada por 100: mostre-a como número com o sufixo **p.p.**, não como porcentagem. Para o eleitorado facultativo e demais totais de pessoas, escolha um único turno no visual.
