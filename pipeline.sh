#!/bin/bash

# 1. Cabecalho: cria/reinicia o ficheiro de log com a data e hora atuais
echo "=== Relatório gerado a: $(date '+%Y-%m-%d %H:%M:%S') ===" > relatorio.log

# 2. Consumo de API: pede o cambio EUR->USD, de forma silenciosa (-s = sem barra de progresso)
RESPOSTA=$(curl -sL --ssl-no-revoke "https://api.frankfurter.app/latest?from=EUR&to=USD")

# 3. Filtragem de JSON: extrai so o valor numerico do dolar
CAMBIO=$(echo "$RESPOSTA" | jq '.rates.USD')

# 4. Executar o Python e guardar a citacao numa variavel
CITACAO=$(PYTHONIOENCODING=utf-8 python scraper.py)

# 5. Escrever no ficheiro de log, ADICIONANDO (>>) sem apagar o cabecalho
echo "Câmbio EUR para USD: $CAMBIO" >> relatorio.log
echo "Citação do dia: \"$CITACAO\"" >> relatorio.log
echo "-----------------------------------------------" >> relatorio.log
