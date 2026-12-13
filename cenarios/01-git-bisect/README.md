# Desafio 01 · Encontre o erro com git bisect

No início, o programa calculava corretamente os ciclos de um lote. Hoje, quatro peças com três ciclos por peça deveriam dar **12 ciclos**, mas o resultado é outro. Descubra o primeiro commit em que o cálculo ficou errado.

## 1. Prepare o cenário

Da pasta do laboratório, execute:

~~~bash
bash cenarios/01-git-bisect/preparar.sh
cd kata-bisect
sh testar.sh
~~~

A falha no último comando é esperada. Ela reproduz o problema na versão atual.

## 2. Marque os pontos de partida

A tag `kata-bom` identifica uma revisão conhecida em que o cálculo funcionava. A tag `kata-ruim` aponta para a revisão atual, que falha.

~~~bash
git bisect start
git bisect bad kata-ruim
git bisect good kata-bom
~~~

O Git seleciona um dos commits entre esses pontos. A partir daqui, conte cada execução de `sh testar.sh` como uma verificação. Sua meta é encontrar o primeiro commit com erro em até quatro verificações.

## 3. Teste o commit atual

~~~bash
sh testar.sh
~~~

Se a mensagem começar com **OK**, rode `git bisect good`. Se começar com **Falha**, rode `git bisect bad`. O Git escolhe o próximo commit. Repita até o Git indicar o primeiro commit ruim (`first bad commit` ou `first 'bad' commit`, conforme a versão).

## 4. Entenda a mudança

Copie o código do commit que o Git identificou e use `git show <hash> -- calcular-ciclos.sh`, substituindo `<hash>` pelo código real. Use o trecho alterado para explicar por que a conta mudou.

Confira `git bisect log` para ver suas decisões. Depois, rode `git bisect reset` para voltar ao ponto em que começou.

## Versão automática

Depois de concluir manualmente, repita com:

~~~bash
git bisect start kata-ruim kata-bom
git bisect run sh ./testar.sh
git bisect reset
~~~

O Git passa a usar o código de saída do teste. `0` marca a versão como boa, `1` como ruim e `125` pula a versão quando o teste não conseguiu executar o cálculo.

[Manual do git bisect](https://git-scm.com/docs/git-bisect)
