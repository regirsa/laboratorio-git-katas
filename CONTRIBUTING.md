# Como contribuir

Proponha uma situação de trabalho que possa ser reproduzida com Git. Exemplos de temas são resolver um conflito ou recuperar um commit com `git reflog`.

1. Faça um fork e crie uma branch. Exemplo: `git switch -c feat/cenario-reflog`.
2. Adicione uma pasta como `cenarios/02-git-reflog/` com um `README.md` e um `preparar.sh`.
3. No README do cenário, descreva o problema, os pré-requisitos, os comandos e o resultado esperado. Deixe a solução separada quando ela puder revelar a resposta do desafio.
4. Faça a preparação em um diretório novo e mantenha a configuração do Git no repositório de treino.
5. Rode o script em uma pasta separada e resolva o cenário seguindo o próprio README. Verifique também o que acontece se tentar preparar o mesmo destino duas vezes.
6. Adicione o cenário ao README da raiz e abra um pull request. Inclua os comandos que você usou para testar.

Use dados fictícios no histórico. Inclua os arquivos que preparam o cenário e mantenha o repositório de treino gerado fora do commit.
