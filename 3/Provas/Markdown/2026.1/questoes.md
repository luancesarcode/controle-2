# EL466 · 3ª unidade · 2026.1 · Questões

[PDF original (2 páginas)](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202026.1%20questoes.pdf) · [Resoluções do semestre](resolucoes.md) · [Índice de provas](../README.md)

Aplicada em 03/07/2026. É a prova mais recente da pasta.

## Q1 · LGR e PI para conversor Zeta

**5,0 pontos · PDF p. 1.** $G(s)=-6(s-5)/(s^2+10s+29)$. A planta tem zero no semiplano direito e um fator real negativo na forma usada no LGR. Realimentação unitária negativa. O projeto precisa zerar o erro ao degrau, manter a estabilidade e ter polos de malha fechada em $-2\pm j0{,}625$.

- **a (1,0)** Para P, com ganho de qualquer sinal, prove qual requisito básico é violado.
- **b (1,5)** Para I, considere o LGR dos dois sinais de ganho. Mostre qual requisito deixa de ser atendido pelo ramo que satisfaz os outros dois.
- **c (2,5)** Para PI, escolha o sinal adequado de $K$ e determine $K$ e $z$ com refinamento do LGR. Verifique os três requisitos.

## Q2 · Identificação e projeto por Bode

**5,0 pontos · PDF pp. 1–2.** Planta tipo 0 com três polos e nenhum zero, sensor unitário e realimentação negativa. A Figura 2 mostra as FTMAs de dois controladores com $K=1$.

- **a (1,0)** Identifique as estruturas dos controladores pelas características das curvas.
- **b (1,0)** Leia MF, MG e passagem nos dois casos e avalie a estabilidade.
- **c (1,0)** Ajuste o ganho separadamente para MF de 80° nos dois casos e informe as passagens.
- **d (2,0)** Parta novamente das curvas com $K=1$. Insira um zero em cada controlador e ajuste ganho para atingir MF de 80° com maior passagem. Informe zeros, ganhos e novas passagens e compare os transitórios.

## Figuras da prova

### Figura 1

![Diagrama do conversor Zeta com zero no semiplano direito](figuras/questoes-fig-01.webp)

Diagrama do conversor Zeta com zero no semiplano direito. [PDF, p. 1](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202026.1%20questoes.pdf#page=1)

### Figura 2

![Bode da FTMA1 e da FTMA2 para K = 1](figuras/questoes-fig-02.webp)

Bode da FTMA1 e da FTMA2 para K = 1. [PDF, p. 2](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202026.1%20questoes.pdf#page=2)

## Texto extraído por página

O texto preserva a ordem das páginas. Confira no PDF as frações, os radicais, os expoentes e os símbolos que apareçam deslocados na extração.

### Página 01

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202026.1%20questoes.pdf#page=1)

```text
EL466 · ENGENHARIA DE CONTROLE 2 · UFPE/CTG/DEE

Prova da 3ª Unidade, 2026.1
Aplicada em 03/07/2026 · 2 questões

Questão 1 5,0 pontos

Considere o sistema de controle em malha fechada da tensão de saída de um conversor c.c.-c.c. Zeta visto
na Figura 1. Note que a planta é fase não-mínima, subamortecida e com sinal negativo. O projetista
necessita atender aos seguintes requisitos de projeto: 1) erro nulo estacionário para entradas do tipo
degrau; 2) sistema de controle estável; 3) ter um par de polos em malha fechada em −2 ± j0,625. Ele
seguiu estes passos:

a) · 1,0 pt ao considerar o controlador Gc (s) = K , com K > 0 ou K < 0, o projetista notou que violava

                 um requisito básico de projeto. Que requisito era esse? Prove matematicamente;

b) · 1,5 pt ao considerar o controlador Gc (s) = K/s, o projetista plotou os LGRs com K > 0 e com

                 K < 0. Para um dos LGRs, notou que atendia a dois dos três requisitos e violava um. Qual
                 requisito que o projeto violou? Prove matematicamente;

c) · 2,5 pt ao considerar o controlador Gc (s) = K(s + z)/s, o projetista plotou os LGRs com K > 0 e

                 com K < 0 para uma posição genérica do zero em −z . Ele notou que um dos LGRs poderia
                 dar um projeto promissor. Assim, usando a regra adequada de refinamento, ele projetou o
                 valor de z e de K , atendendo aos três requisitos. Que valores ele encontrou de K e z ? Prove
                 matematicamente.

  Figura 1: Diagrama de blocos do sistema de controle em malha fechada da tensão de saída de um conversor c.c.-c.c. Zeta.

Questão 2 5,0 pontos

Considere o sistema de controle em malha fechada da posição de um robô de competição, em que a
planta, G(s), não possui zeros, tem três polos e é tipo 0. O sensor, H(s), é unitário e a realimentação é
negativa. O projetista inicialmente pensou em dois possíveis controladores: Gc1 (s) e Gc2 (s), onde os

ganhos foram inicializados em K = 1. O diagrama de Bode das FTMAs pode ser visto na Figura 2, em que
FTMA1 corresponde ao sistema com o controlador Gc1 (s) e FTMA2 com o controlador Gc2 (s). Com base

na análise do diagrama de Bode da Figura 2, responda:
```

### Página 02

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202026.1%20questoes.pdf#page=2)

```text
a) · 1,0 pt a partir dos diagramas de Bode e do conhecimento de G(s), defina a estrutura dos

                 controladores Gc1 (s) e Gc2 (s) escolhidos. Justifique sua resposta a partir das características

                 marcantes de cada sistema de controle;

b) · 1,0 pt determine as margens de fase e ganho e a frequência de passagem dos dois controladores

                 nas condições iniciais de ganho vistas na Figura 2. Avalie a estabilidade de ambos;

c) · 1,0 pt a partir do projeto inicial visto na Figura 2, recalcule os ganhos de cada controlador de forma

                 que ambos atinjam a mesma M F de 80°. Informe a frequência de passagem obtida em cada
                 caso;

d) · 2,0 pt considere que o projetista resetou o ganho dos controladores (K = 1) e decidiu inserir um

                 zero em cada um deles, com o objetivo de acelerar suas respostas transitórias. Aloque cada
                 zero (mantendo a M F em 80°), determine as novas frequências de passagem e ajuste os
                 ganhos de forma a garantir o cruzamento por 0 dB de ambos. Compare os resultados com a
                 letra (c) e avalie se os transitórios aceleraram.

         Figura 2: Diagrama de Bode das FTMAs de dois sistemas de controle de posição de um robô de competição.
```
