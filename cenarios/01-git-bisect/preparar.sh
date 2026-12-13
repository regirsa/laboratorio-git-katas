#!/usr/bin/env bash
set -euo pipefail

destino="${1:-kata-bisect}"
if [[ $destino != /* ]]; then
  destino="./$destino"
fi

if ! command -v git >/dev/null; then
  printf 'Instale o Git antes de preparar o cenário.\n' >&2
  exit 1
fi

if ! mkdir -- "$destino"; then
  printf 'Use um caminho novo para o exercício.\n' >&2
  exit 1
fi

cd -- "$destino"

# O exercício precisa de um Git separado, mesmo se o chamador já estiver em outro repo.
while IFS= read -r variavel; do
  unset "$variavel"
done < <(git rev-parse --local-env-vars)

git init --quiet --initial-branch=main --template=
git config --local user.name 'Laboratório Git Katas'
git config --local user.email 'git-katas@example.invalid'
git config --local commit.gpgSign false
git config --local tag.gpgSign false
git config --local core.hooksPath .git/hooks

cat > testar.sh <<'SH'
#!/bin/sh

resultado=$(sh ./calcular-ciclos.sh) || exit 125
if [ "$resultado" = '12' ]; then
  printf 'OK: o cálculo retornou 12 ciclos.\n'
  exit 0
fi

printf 'Falha: esperados 12 ciclos, mas o cálculo retornou %s.\n' "$resultado"
exit 1
SH

gravar_calculo() {
  cat > calcular-ciclos.sh <<SH
#!/bin/sh

pecas=4
ciclos_por_peca=3
printf '%s\n' "\$((pecas $1 ciclos_por_peca))"
SH
}

gravar_calculo '*'

for (( revisao = 1; revisao <= 20; revisao++ )); do
  printf 'Revisão de produção %02d\n' "$revisao" >> registro.txt

  if (( revisao == 13 )); then
    gravar_calculo '+'
  fi

  git add -- calcular-ciclos.sh testar.sh registro.txt
  git commit --quiet -m "$(printf 'Registra revisão %02d do lote' "$revisao")"

  if (( revisao == 5 )); then
    git tag kata-bom
  fi
done

git tag kata-ruim

printf 'Cenário criado em %s\n' "$PWD"
printf 'Use kata-bom e kata-ruim como pontos de partida do git bisect.\n'
