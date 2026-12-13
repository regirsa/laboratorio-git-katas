# Laboratório Git Katas

Aprenda Git reproduzindo situações de trabalho em repositórios de treino. Cada cenário traz um problema, um script para preparar o histórico e um roteiro para investigar o que aconteceu.

## Primeiro desafio

[Encontre um erro no cálculo de ciclos CNC com git bisect](cenarios/01-git-bisect/README.md).

São 20 commits em um repositório local de treino. Você parte de uma versão que funciona e outra que falha. O objetivo é descobrir qual commit introduziu o erro em até quatro verificações, depois de marcar esses dois pontos.

## Comece aqui

Use Git 2.28 ou mais recente e Bash. No Windows, abra o Git Bash. No Android, use o Termux com Git instalado.

A partir da pasta deste projeto, rode:

~~~bash
bash cenarios/01-git-bisect/preparar.sh
cd kata-bisect
~~~

O script cria um repositório novo em `kata-bisect/`. O histórico do exercício fica nessa pasta. O comando `git status` dentro dela mostra o estado do repositório de treino. Para repetir o exercício em outro diretório, passe o nome desejado ao script.

## Como o laboratório está organizado

| Caminho | Conteúdo |
| --- | --- |
| `cenarios/01-git-bisect/README.md` | Enunciado, passos da investigação e interpretação do resultado. |
| `cenarios/01-git-bisect/preparar.sh` | Cria o repositório de treino, os arquivos de exemplo e as tags de partida. |
| `kata-bisect/` | Pasta gerada localmente. Está no `.gitignore` do laboratório. |
| `CONTRIBUTING.md` | Como criar e enviar um novo cenário. |

## Contribua

Crie uma pasta em `cenarios/` com um nome numerado, um enunciado e um script de preparação. Documente como repetir o cenário e como reconhecer a solução. Confira o [roteiro de contribuição](CONTRIBUTING.md).

## Licença

[MIT](LICENSE).
