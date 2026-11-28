# EL466 · 3ª unidade · 2021.2 · Questões

[PDF original (3 páginas)](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202021.2%20questoes.pdf) · [Resoluções do semestre](resolucoes.md) · [Índice de provas](../README.md)

Aplicada em 16/05/2022. Dois itens principais, com 11 pontos somados no enunciado.

## Q1 · LGR e PI do controle de tração

**5,0 pontos · PDF pp. 1–2.** Realimentação unitária. A planta da Figura 1 é $G(s)=100/[(s+10)(s+30)]$. O controlador é $G_c(s)=K_{\rm PI}(s+z)/s$.

- **a (1,5)** Esboce um LGR para cada faixa do zero entre $-10$ e $0$, entre $-30$ e $-10$ e à esquerda de $-30$. Identifique qual faixa permite polo duplo em $-6$.
- **b (1,5)** Use refinamento para achar $-z$ e $K_{\rm PI}$ e confira a faixa.
- **c (1,0)** Liste os polos e zeros de malha fechada. Calcule $T_s(2\%)$ ao manter apenas o polo duplo em $-6$. Compare com $924$ ms para o modelo completo e explique a diferença.
- **d (1,0)** Encontre um PI que preserve a resposta criticamente amortecida com menor $T_s(2\%)$, se possível.

## Q2 · Bode do servomotor

**6,0 pontos · PDF pp. 2–3.** Realimentação negativa, controlador $G_c=K$. A Figura 2 mostra o Bode do laço no ganho original.

- **a (1,0)** Avalie estabilidade pelas margens da curva original.
- **b (1,5)** Determine o ajuste de ganho para MF de 60° e a passagem $f_1$, se for viável.
- **c (1,0)** Decida se é viável deslocar a passagem até $10f_1$ apenas com ganho.
- **d (0,5)** Para $G_c=K(s+z)/(10z)$, posicione o zero uma década abaixo de $10f_1$ e informe $z$ em rad/s.
- **e (1,0)** Ajuste o ganho para $10f_1$ e obtenha a margem de fase com a inclusão do zero.
- **f (1,0)** Deduza o erro estacionário ao degrau pelo comportamento de baixa frequência.

## Figuras da prova

### Figura 1

![Sistema de tração com PI e realimentação unitária](figuras/questoes-fig-01.webp)

Sistema de tração com PI e realimentação unitária. [PDF, p. 2](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202021.2%20questoes.pdf#page=2)

### Figura 2

![Bode da FTMA do servomotor com ganho original](figuras/questoes-fig-02.webp)

Bode da FTMA do servomotor com ganho original. [PDF, p. 3](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202021.2%20questoes.pdf#page=3)

## Texto extraído por página

O texto preserva a ordem das páginas. Confira no PDF as frações, os radicais, os expoentes e os símbolos que apareçam deslocados na extração.

### Página 01

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202021.2%20questoes.pdf#page=1)

```text
EL466 · ENGENHARIA DE CONTROLE 2 · UFPE/CTG/DEE

Prova da 3ª Unidade, 2021.2
Aplicada em 16/05/2022 · 2 questões

Questão 1 5,0 pontos

Considere o sistema de controle de tração de um veículo off-road visto na Figura 1. Para alcançar erro nulo
estacionário para entradas em degrau tendo dois graus de liberdade (Kpi e −z ), o projetista escolheu o

controlador do tipo PI. Siga os passos:

a) · 1,5 pt esboce (sem refinar) o LGR do sistema de controle considerando a posição do zero (−z ) nos
                 seguintes intervalos: i) entre 0 e −10; ii) entre −10 e −30; iii) entre −30 e −∞. Para cada
                 intervalo, esboce um único LGR, escolhendo uma posição aleatória para o zero dentro do
                 intervalo. Baseado nos três esboços feitos, responda qual o intervalo do zero que possibilita o
                 sistema de controle em malha fechada ter dois polos reais e iguais na posição −6;

b) · 1,5 pt usando as regras de refinamento do LGR, encontre os valores numéricos do zero (−z ) e do
                 ganho Kpi que façam o sistema de controle em malha fechada ter dois polos reais e iguais na

                 posição −6. Verifique se o valor encontrado do zero corresponde ao intervalo escolhido na
                 letra (a);

c) · 1,0 pt para o controlador projetado no item (b), encontre os polos e zeros em malha fechada do

                 sistema de controle. Despreze todos os polos e zeros menos o par de polos em −6 e calcule
                 o tempo de acomodação (critério 2%) da resposta a uma entrada do tipo degrau unitário.
                 Sabendo que a resposta real ao degrau (sem desprezar nenhum polo ou zero) possui
                 Ts (2%) = 924 ms, explique o porquê da diferença nos tempos em função da posição dos

                 zeros e polos desprezados no plano s;

d) · 1,0 pt é possível reduzir o tempo de acomodação do sistema de controle de tração mantendo a

                 característica criticamente amortecida na sua resposta ao degrau? Qual seria a alteração
                 realizada no zero e ganho do controlador PI e qual o tempo de acomodação encontrado?
```

### Página 02

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202021.2%20questoes.pdf#page=2)

```text
                        Figura 1: Diagrama de blocos do sistema de controle de tração de um veículo off-road.

Questão 2 6,0 pontos

Considere o sistema de controle em malha fechada da posição de um servomotor industrial, cuja FTMA
contém um controlador Gc (s) = K , uma planta G(s) e um sensor H(s), com realimentação negativa. O

diagrama de Bode desta FTMA pode ser visto na Figura 2. Siga os passos:

a) · 1,0 pt considerando o controlador Gc (s) = K aplicado na FTMA cujo diagrama de Bode é visto na

                 Figura 2, é possível afirmar que o sistema de controle é estável? Justifique sua resposta
                 através do conceito de margens de fase e de ganho;

b) · 1,5 pt é possível ajustar o ganho K do controlador para se obter uma margem de fase de 60°? Se

                 sim, determine o novo ganho e a frequência de passagem (0 dB) obtida?

c) · 1,0 pt nomeando a frequência de passagem encontrada na letra (b) de f1 , o projetista deseja levá-la

                 uma década acima, ou seja, para 10f1 , de forma a reduzir o tempo de acomodação da

                 resposta ao degrau. É possível realizar esse aumento da frequência de passagem só com o
                 ajuste do ganho K do controlador e tornar o sistema de controle viável? Justifique sua
                 resposta pela análise do diagrama de Bode;

d) · 0,5 pt para aumentar a fase do diagrama de Bode na frequência de interesse 10f1 , o projetista

                 modificou o controlador inserindo um zero. Com essa inserção, o controlador se tornou
                 Gc (s) = K(s + z)/(10z). O termo 10z tem o objetivo de manter a magnitude do diagrama de

                 Bode inalterada na frequência de interesse 10f1 , enquanto sua fase aumenta

                 aproximadamente 90°. Para isso dar certo, o valor de z tem que ser projetado numa
                 frequência uma década abaixo da frequência de interesse. Qual o valor de z (sempre dado
                 em rad/s) que atende a este critério?

e) · 1,0 pt assuma o controlador Gc (s) = K(s + z)/(10z), com o valor de z definido na letra (d) e o

                 valor de K sendo o original da Figura 2. Qual o ajuste no ganho K necessário para que a
                 frequência de passagem se torne 10f1 ? Considerando o efeito do zero e o ajuste do ganho K

                 , qual é a margem de fase obtida?

f) · 1,0 pt determine o valor do erro estacionário para entradas do tipo degrau. Justifique sua resposta

                 em função da análise do Diagrama de Bode.
```

### Página 03

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202021.2%20questoes.pdf#page=3)

```text
Figura 2: Diagrama de Bode da FTMA do sistema de controle da posição de um servomotor industrial.
```
