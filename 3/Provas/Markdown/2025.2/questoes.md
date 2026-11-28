# EL466 · 3ª unidade · 2025.2 · Questões

[PDF original (3 páginas)](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202025.2%20questoes.pdf) · [Resoluções do semestre](resolucoes.md) · [Índice de provas](../README.md)

Aplicada em 17/12/2025.

## Q1 · Sinal do ganho no LGR

**3,0 pontos · PDF p. 1.** A Figura 1 mostra $G(s)=-500/(s^2+20s+125)$, com realimentação unitária e $G_c=K_{\rm PI}(s+10)/s$.

- **a–b (1,0 cada)** Esboce os LGRs para $K_{\rm PI}>0$ e $K_{\rm PI}<0$, respectivamente. Discuta estabilidade.
- **c (1,0)** Indique uma posição de polos de malha fechada que provavelmente minimize $T_s$.

## Q2 · PID por Ziegler–Nichols em malha fechada

**2,0 pontos · PDF pp. 1–2.** Planta sem zeros, com polos em $-2$ e $-0{,}5\pm j$ e $G(0)=2$, em realimentação unitária negativa. Use o método de malha fechada, detalhando como obteve os coeficientes da tabela e $K_p,K_i,K_d$. Use a [tabela no formulário](../../../Estudo/Formulario.md#zieglernichols) ou a do PDF, p. 2.

## Q3 · Projeto de PI e PID por Bode

**5,0 pontos · PDF pp. 2–3.** Planta sem zeros e sensor unitário em realimentação negativa. A Figura 2 mostra $\mathrm{FTMA}_1=G$ e $\mathrm{FTMA}_2=G/s$ com $K=1$.

- **a (1,0)** Determine tipo, ordem e ganho estático da planta.
- **b (1,0)** Leia MF, MG e passagem de cada FTMA. Compare robustez e rapidez.
- **c (1,5)** Projete PI com passagem superior à da FTMA2 e MF igual à da FTMA1. Informe zero, ganho e passagem.
- **d (1,5)** Projete PID de zero duplo com passagem superior à de (c) e MF igual à da FTMA1. Informe zero, ganho e passagem e compare com a FTMA1.

## Figuras da prova

### Figura 1

![Diagrama do controle de tração com planta de ganho estático negativo](figuras/questoes-fig-01.webp)

Diagrama do controle de tração com planta de ganho estático negativo. [PDF, p. 1](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202025.2%20questoes.pdf#page=1)

### Figura 2

![Bode da FTMA1 e da FTMA2 para K = 1](figuras/questoes-fig-02.webp)

Bode da FTMA1 e da FTMA2 para K = 1. [PDF, p. 3](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202025.2%20questoes.pdf#page=3)

## Texto extraído por página

O texto preserva a ordem das páginas. Confira no PDF as frações, os radicais, os expoentes e os símbolos que apareçam deslocados na extração.

### Página 01

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202025.2%20questoes.pdf#page=1)

```text
EL466 · ENGENHARIA DE CONTROLE 2 · UFPE/CTG/DEE

Prova da 3ª Unidade, 2025.2
Aplicada em 17/12/2025 · 3 questões

Questão 1 3,0 pontos

Considere o sistema de controle de tração de um veículo off-road visto na Figura 1. Note que seu ganho
estático é negativo. Para alcançar erro nulo estacionário para entradas em degrau tendo dois graus de
liberdade, o projetista escolheu o controlador do tipo PI, sendo o zero projetado em −10 e
Kpi ∈ (−∞, +∞). Siga os passos:

a) · 1,0 pt esboce (sem refinar) o LGR do sistema de controle considerando Kpi > 0. Comente sobre a

                 estabilidade deste sistema de controle;

b) · 1,0 pt esboce (sem refinar) o LGR do sistema de controle considerando Kpi < 0. Comente sobre a

                 estabilidade deste sistema de controle;

c) · 1,0 pt baseado nos LGRs das letras (a) e (b), escolha uma posição adequada para os polos em
                 malha fechada que provavelmente darão o menor tempo de acomodação Ts . Justifique sua

                 escolha.

                     Figura 1: Diagrama de blocos do sistema de controle de tração de um veículo off-road.

Questão 2 2,0 pontos

Considere uma planta industrial de 3ª ordem, sem zeros, com três polos nas posições −2 e −0,5 ± j e com
ganho estático, G(0), igual a 2. Assuma realimentação unitária negativa quando necessário. Projete o
controlador PID usando o método de Ziegler-Nichols de malha fechada (use a Tabela 1). Não esqueça de
detalhar como os coeficientes de Ziegler-Nichols foram encontrados e de calcular os ganhos finais Kp , Ki e

Kd do controlador PID.

Tabela 1: método de malha fechada de Ziegler-Nichols.
```

### Página 02

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202025.2%20questoes.pdf#page=2)

```text
  Tipo                             Kp                                    Ti                           Td

  P                                0,50Kcr                               -                            -

                                                                         Pcr
  PI                               0,45Kcr                                                            -

                                                                         1,2

                                                                         Pcr                              Pcr
  PID                              0,60Kcr

                                                                          2                                8

Questão 3 5,0 pontos
Considere o sistema de controle em malha fechada da posição de um robô de competição, em que a
planta, G(s), não possui zeros, o sensor, H(s), é unitário e a realimentação é negativa. O projetista
inicialmente pensou em dois possíveis controladores: Gc1 (s) = K e Gc2 (s) = K/s, onde os ganhos foram

inicializados em K = 1. O diagrama de Bode das FTMAs pode ser visto na Figura 2, em que FTMA1
corresponde ao sistema com o controlador Gc1 (s) e FTMA2 com o controlador Gc2 (s). Com base na análise

do diagrama de Bode da Figura 2, responda:

a) · 1,0 pt qual é o tipo da planta G(s)? Qual é a ordem da planta G(s)? Qual é o ganho estático

                 aproximado da planta, G(0)? Justifique suas respostas;

b) · 1,0 pt quais são as margens de fase, as margens de ganho e a frequência de passagem de cada

                 um dos sistemas de controle? Qual dos dois sistemas é mais estável? Qual dos dois sistemas
                 é o mais rápido? Justifique suas respostas;

c) · 1,5 pt considere agora um controlador PI, Gc3 (s) = K(s + z)/s. Projete o zero e o ganho de Gc3 de

                 forma que o sistema de controle tenha uma frequência de passagem maior do que a da
                 FTMA2, mantendo uma margem de fase igual à da FTMA1. Explicite a frequência de
                 passagem encontrada;

d) · 1,5 pt considere agora um controlador PID, Gc4 (s) = K(s + z)2 /s. Projete o zero duplo e o ganho

                 de Gc4 de forma que o sistema de controle tenha uma frequência de passagem maior do que

                 a da letra (c), mantendo uma margem de fase igual à da FTMA1. Explicite a frequência de
                 passagem encontrada e a compare com a frequência de passagem da FTMA1.
```

### Página 03

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202025.2%20questoes.pdf#page=3)

```text
Figura 2: Diagrama de Bode das FTMAs de dois sistemas de controle de posição de um robô de competição.
```
