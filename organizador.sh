#!/bin/bash
# Script organizador.sh - Semana 1 do Plano Profissional Linux
# Organiza arquivos em pastas conforme suas extensões

# Criar as pastas, se ainda não existirem
mkdir -p documentos imagens scripts outros

# Mover arquivos por extensão
mv *.txt *.pdf *.doc documentos/ 2>/dev/null
mv *.jpg *.jpeg *.png imagens/ 2>/dev/null
mv *.sh *.py scripts/ 2>/dev/null

# Mover os demais arquivos
for file in *; do
    if [[ -f "$file" && "$file" != "organizador.sh" ]]; then
        mv "$file" outros/ 2>/dev/null
    fi
done

# Criar log da execução
echo "[✔] Organização concluída em: $(date)" >> log_organizador.txt
echo "Arquivos organizados com sucesso!"

