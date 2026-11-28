# EL466 · 3ª unidade · 2023.2 · Questões

[PDF original (2 páginas)](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202023.2%20questoes.pdf) · [Resoluções do semestre](resolucoes.md) · [Índice de provas](../README.md)

Aplicada em 20/03/2024.

## Q1 · LGR no controle de pressão da caldeira

**5,0 pontos · PDF p. 1.** A Figura 1 mostra $G(s)=(s+2)/(s+1{,}5)^2$ com realimentação unitária.

- **a (1,0)** Esboce o LGR com controlador P e obtenha um ganho não nulo que produza dois polos reais iguais.
- **b (1,5)** Projete um PI para que o novo polo duplo fique duas vezes mais distante do eixo imaginário que o anterior. Esboce o LGR.
- **c (0,5)** Compare os tempos de acomodação de (a) e (b) pelos polos e zeros de malha fechada.
- **d (2,0)** Projete outro PI para um par de polos conjugados que corresponda a $M_p=5\%$ e $T_s(2\%)=1$ s.

## Q2 · Bode no controle de tensão de conversor c.c.

**5,0 pontos · PDF pp. 1–2.** A Figura 2 mostra a FTMA com P unitário e sensor unitário.

- **a (1,5)** Projete P para MF de 30° e dê a passagem em Hz.
- **b (0,5)** Para esse P, estime o ganho DC do laço e $e_{ss}$ ao degrau.
- **c (2,0)** Projete I para MF de 60° e dê a passagem em Hz.
- **d (1,0)** Um PI de $K_p=3{,}236$ e zero em $-100\pi/\sqrt{3}$ cruza 0 dB em 50 Hz. Determine sua MF e avalie a estabilidade.

## Figuras da prova

### Figura 1

![Diagrama do controle de pressão da caldeira](figuras/questoes-fig-01.webp)

Diagrama do controle de pressão da caldeira. [PDF, p. 1](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202023.2%20questoes.pdf#page=1)

### Figura 2

![Bode da planta do conversor c.c.](figuras/questoes-fig-02.webp)

Bode da planta do conversor c.c.. [PDF, p. 2](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202023.2%20questoes.pdf#page=2)

## Texto extraído por página

O texto preserva a ordem das páginas. Confira no PDF as frações, os radicais, os expoentes e os símbolos que apareçam deslocados na extração.

### Página 01

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202023.2%20questoes.pdf#page=1)

```text
EL466 · ENGENHARIA DE CONTROLE 2 · UFPE/CTG/DEE

Prova da 3ª Unidade, 2023.2
Aplicada em 20/03/2024 · 2 questões

Questão 1 5,0 pontos

Considere o sistema de controle em malha fechada da pressão de uma caldeira industrial visto na Figura 1.
Siga os passos:

a) · 1,0 pt considere inicialmente um controlador Gc (s) do tipo P e esboce o LGR. Usando as regras de

                 refinamento, projete o ganho (não-nulo) do controlador de forma que apareça, em malha
                 fechada, um par de polos reais e iguais. Determine o valor do ganho e a posição deste par de
                 polos;

b) · 1,5 pt objetivando obter erro nulo estacionário para entradas do tipo degrau, o projetista trocou o

                 controlador Gc (s) do tipo P por um PI. Usando as regras de refinamento, projete o ganho e o

                 zero do PI (não-nulos) de forma que surja um par de polos reais e iguais em malha fechada
                 com o dobro da distância para o eixo jω em comparação com a distância do par de polos da
                 letra (a). Esboce o LGR resultante;

c) · 0,5 pt baseado na posição dos polos e zeros em malha fechada dos sistemas de controle da letra

                 (a) e (b), responda qual dos sistemas tem o menor tempo de acomodação e porquê;

d) · 2,0 pt considerando novamente o controlador Gc (s) do tipo PI, use as regras de refinamento e

                 projete o ganho e o zero do PI (não-nulos) de forma que surja um par de polos complexos
                 conjugados em malha fechada com Mp (%) = 5% e Ts (2%) = 1 s.

                    Figura 1: Sistema de controle em malha fechada da pressão de uma caldeira industrial.

Questão 2 5,0 pontos

Considere o sistema de controle em malha fechada da tensão de um conversor c.c., cujo sensor é unitário e
cujo controlador P foi inicializado com ganho unitário, de forma que a FTMA obtida é mostrada na Figura 2.
Siga os passos:

a) · 1,5 pt projete o ganho do controlador P de forma que o sistema alcance uma margem de fase de

                 30°. Qual é a frequência de passagem por 0 dB (dada em Hertz) após o projeto;
```

### Página 02

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202023.2%20questoes.pdf#page=2)

```text
b) · 0,5 pt para o controlador projetado na letra (a), estime o ganho da nova FTMA na frequência nula e

                 responda qual é o erro estacionário do sistema de controle para uma entrada do tipo degrau
                 unitário;

c) · 2,0 pt objetivando melhorar o erro estacionário, o controlador P é trocado por um controlador I.

                 Projete o ganho do controlador I de forma que o sistema alcance uma margem de fase de 60°
                 . Qual é a frequência de passagem por 0 dB (dada em Hertz) após o projeto;

d) · 1,0 pt o projetista decide projetar um controlador PI, cujo ganho é 3,236 e zero é −100π/             3. Este

                 projeto tem frequência de passagem de 0 dB de 50 Hz. Qual é a margem de fase da FTMA
                 após projeto. O sistema é estável?

                   Figura 2: FTMA do sistema de controle em malha fechada da tensão de um conversor c.c.
```
