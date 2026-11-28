# EL466 · 3ª unidade · 2023.1 · Questões

[PDF original (3 páginas)](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202023.1%20questoes.pdf) · [Resoluções do semestre](resolucoes.md) · [Índice de provas](../README.md)

Aplicada em 27/09/2023.

## Q1 · Controle em cascata

**2,0 pontos · PDF p. 1.**

- **a (0,50)** Dê a ordem mínima da planta para o controle em cascata e justifique.
- **b (0,75)** Explique quando ele é opcional e quando é necessário.
- **c (0,75)** Relacione as dinâmicas das malhas interna e externa e explique a regra de separação.

## Q2 · Lógica do controlador da Figura 1

**2,0 pontos · PDF pp. 1–2.**

- **a (0,50)** Identifique a estratégia que realimenta o multiplicador.
- **b (0,75)** Explique quando é usada e qual benefício traz.
- **c (0,75)** Explique a lógica do diagrama quando há saturação e quando ela termina.

## Q3 · Projeto de P, I e PI por Bode

**6,0 pontos · PDF pp. 2–3.** A planta tem $N$ polos e nenhum zero. A Figura 2 mostra $G(s)$ com controlador e sensor unitários em realimentação negativa.

- **a (0,50)** Determine o tipo da planta e o comportamento do erro ao degrau.
- **b (1,50)** Projete $G_c=K_p$ para MF de 60°. Dê $f_c$ em Hz e $K_p$.
- **c (2,00)** Repita para $G_c=K_i/s$.
- **d (2,00)** Projete $G_c=K_p(s+z)/s$ para MF de 60° e $f_c$ entre as de (b) e (c). Dê $f_c$, $z$ e $K_p$.

## Figuras da prova

### Figura 1

![Diagrama de blocos da questão 2](figuras/questoes-fig-01.webp)

Diagrama de blocos da questão 2. [PDF, p. 2](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202023.1%20questoes.pdf#page=2)

### Figura 2

![Bode da planta industrial com controlador e sensor unitários](figuras/questoes-fig-02.webp)

Bode da planta industrial com controlador e sensor unitários. [PDF, p. 3](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202023.1%20questoes.pdf#page=3)

## Texto extraído por página

O texto preserva a ordem das páginas. Confira no PDF as frações, os radicais, os expoentes e os símbolos que apareçam deslocados na extração.

### Página 01

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202023.1%20questoes.pdf#page=1)

```text
EL466 · ENGENHARIA DE CONTROLE 2 · UFPE/CTG/DEE

Prova da 3ª Unidade, 2023.1
Aplicada em 27/09/2023 · 3 questões

Questão 1 2,0 pontos

Com relação ao controle em cascata, responda às seguintes questões:

a) · 0,50 pt qual é a ordem mínima que um sistema deve ter para permitir a aplicação do controle em

                  cascata e porquê;

b) · 0,75 pt em que situação o controle em cascata é opcional? Em que situação é obrigatório? Por que?

c) · 0,75 pt qual regra que relaciona as malhas interna e externa deve ser obedecida para garantir o

                  correto funcionamento do controle em cascata e porquê.

Questão 2 2,0 pontos

Com relação ao diagrama de blocos da Figura 1, responda às seguintes questões:

a) · 0,50 pt a realimentação para o multiplicador dentro do controlador é uma estratégia comumente

                  usada em alguns sistemas. Qual é o nome desta estratégia?

b) · 0,75 pt em que situações esta estratégia deve ser usada e qual é o benefício que ela traz ao
                  sistema de controle?

c) · 0,75 pt explique a lógica por trás da estratégia usando o diagrama de blocos.
```

### Página 02

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202023.1%20questoes.pdf#page=2)

```text
                                          Figura 1: Diagrama de blocos da 2ª Questão.

Questão 3 6,0 pontos

Considere um sistema de controle em malha fechada contendo um controlador Gc1 (s) = 1, uma planta

industrial, G(s), com N polos e nenhum zero, um sensor H(s) = 1 e uma realimentação negativa. A FTMA
deste sistema, apresentada na Figura 2, representa o ponto de partida do projeto. Com base no diagrama
de Bode da Figura 2, responda:

a) · 0,50 pt informe o tipo da planta G(s). O que se pode falar sobre o erro estacionário do sistema
                  controle para entradas do tipo degrau?

b) · 1,50 pt troque o controlador Gc1 (s) = 1 por Gc2 (s) = Kp (proporcional). Projete o controlador para

                  que o sistema de controle seja estável com uma margem de fase de 60°. Explicite o valor da
                  frequência de passagem obtida (em Hz) e do ganho Kp ;

c) · 2,00 pt troque o controlador Gc1 (s) = 1 por Gc3 (s) = Ki /s (integral). Projete o controlador para que

                  o sistema de controle seja estável com uma margem de fase de 60°. Explicite o valor da
                  frequência de passagem obtida (em Hz) e do ganho Ki ;

d) · 2,00 pt troque o controlador Gc1 (s) = 1 por Gc4 (s) = Kp (s + z)/s (proporcional-integral). Projete o

                  controlador para que o sistema de controle seja estável com uma margem de fase de 60°
                  para uma frequência de passagem entre os valores obtidos nas letras (b) e (c). Escolha a
                  frequência de passagem (em Hz) entre os valores das letras (b) e (c) e calcule os valores do
                  zero z e do ganho Kp para atingir a margem de fase de 60° na frequência escolhida.
```

### Página 03

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202023.1%20questoes.pdf#page=3)

```text
Figura 2: Diagrama de Bode da FTMA contendo a planta industrial e o controlador e sensor unitários.
```
