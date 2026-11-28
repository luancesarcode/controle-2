# EL466 · 3ª unidade · 2024.1 · Resoluções

[PDF original (7 páginas)](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202024.1%20resolucoes.pdf) · [Questões do semestre](questoes.md) · [Índice de provas](../README.md)

## Q1 · PI por LGR (pp. 1–3)

- **a–b.** $K=-\sigma^2(\sigma+30)/[100(\sigma+z)]$. Impondo $K'(-7{,}5)=0$, $z=3$. Os pontos são $0$ com $K=0$ (origem dos ramos), $-7{,}5$ com $K=2{,}8125$ e $-12$ com $K=2{,}88$.
- **c.** Polos $0$ duplo e $-30$, zero em $-3$. Segmentos reais $(-30,-3)$, assíntotas verticais em $\sigma_a=-13{,}5$. Os ramos da origem voltam ao eixo real em $-7{,}5$, um vai a $-3$ e o outro encontra o ramo de $-30$ em $-12$.
- **d.** Para $K=2{,}8125$, os polos são $-7{,}5$ duplo e $-15$. Para $K=2{,}88$, são $-12$ duplo e $-6$. A posição do polo mais lento favorece o primeiro pela análise modal. As curvas completas da p. 3 dão $T_s\approx0{,}88$ s nos dois, com cerca de 23% de sobressinal.

## Q2 · Projeto por Bode (pp. 3–7)

- **a.** Tipo 0, ordem 3 e $G(0)\approx0{,}1$, logo $e_{ss}\approx0{,}9091$. Sem cruzar 0 dB (MF indicada como $\infty$). MG $\approx61{,}7$ dB com fase de $-180^\circ$ por volta de 53 Hz.
- **b.** Para P, $f_c\approx10{,}8$ Hz e $K_p\approx83{,}18$.
- **c.** Para I, $f_c\approx0{,}802$ Hz e $K_i\approx56{,}56$.
- **d.** Para o PI, em 3 Hz o zero dá $+45^\circ$, o polo na origem dá $-90^\circ$ e a planta dá $-75^\circ$. Logo MF $\approx60^\circ$. Com magnitude da planta $-26{,}7$ dB e ganho do fator $(s+z)/s$ igual a $\sqrt2$, $K_p\approx15{,}29$. O PI tem passagem maior que o I e resposta mais rápida neste exemplo.

## Texto extraído por página

O texto preserva a ordem das páginas. Confira no PDF as frações, os radicais, os expoentes e os símbolos que apareçam deslocados na extração.

### Página 01

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202024.1%20resolucoes.pdf#page=1)

```text
EL466 · ENGENHARIA DE CONTROLE 2 · UFPE/CTG/DEE

Prova da 3ª Unidade, 2024.1 · Resoluções
Aplicada em 16/08/2024 · 2 questões · 2 resoluções

Resolução da questão 1 4,0 pontos
                                 K(s + z)                      100
Com o PI Gc (s) =                         e a planta G(s) =           , a FTMA tem dois polos na origem (tipo 2, logo
                                                            s(s + 30)

                                    s
ess = 0 para degrau e rampa).

a)

                                                                                                100(s + z)
                                                     K Gc (s)G(s)H(s) = −1 ⇒ K                              = −1
                                                                                                s2 (s + 30)

Dois polos reais e iguais ocorrem nos pontos de saída e entrada no eixo real. Usa-se esta regra de
refinamento. Fazendo s = σ e isolando K :

                                                                     σ 2 (σ + 30)    σ 3 + 30σ 2
                                                              K=−                 =−
                                                                     100(σ + z)      100(σ + z)

                                   dK
                                      = 0 ⇒ −(3σ 2 + 60σ) ⋅ 100(σ + z) + (σ 3 + 30σ 2 ) ⋅ 100 = 0

                                   dσ
                −3σ 3 − 3σ 2 z − 60σ 2 − 60σz + σ 3 + 30σ 2 = 0 ⇒ −2σ 3 − 30σ 2 − 3σ 2 z − 60σz = 0
                                                                              −2σ 3 − 30σ 2
                                                                         z=
                                                                               3σ 2 + 60σ

Substituindo σ = −7,5 como um ponto de entrada ou saída:

                                                     −2(−7,5)3 − 30(−7,5)2   843,75 − 1687,5
                                    z=                       2
                                                                           =                 ⇒ z=3
                                                      3(−7,5) + 60(−7,5)      168,75 − 450

b) Aproveitando o polinômio dK/dσ = 0 e considerando z = 3:

                                   −2σ 3 − 30σ 2 − 9σ 2 − 180σ = 0 ⇒ −2σ 3 − 39σ 2 − 180σ = 0

                                                               ⎧σ = 0 ⇒ K = 0
                                                               ⎨σ = −12 ⇒ K = 2,88
                                                               ⎩

                                                                σ = −7,5 ⇒ K = 2,8125
                        100(s + 3)
c) FTMA: K                          = −1.
                        s2 (s + 30)

         Polos em MA: 0; 0; −30. Zeros em MA: −3; ∞; ∞ (3 ramos simétricos horizontalmente).

                         ∑p − ∑z    (−30) − (−3)    27
             σa =                 =              =−    = −13,5,                                      θa = (2n + 1)90° = 90°; 270°
                          np − nz      3−1          2

Pontos de saída e entrada:

                        K = 0 ⇒ σ = 0,                        K = 2,8125 ⇒ σ = −7,5,                          K = 2,88 ⇒ σ = −12
```

### Página 02

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202024.1%20resolucoes.pdf#page=2)

![LGR com zero em −3](figuras/resolucoes-fig-01.webp)

```text
Os dois ramos que partem da origem formam um laço pelo semiplano esquerdo e voltam ao eixo real em
−7,5; daí, um ramo segue para o zero em −3 e o outro para a esquerda, onde encontra o ramo que vem de
−30 no ponto −12 e os dois saem do eixo real rumo às assíntotas verticais em −13,5.

                   LGR do PI com o zero em −3

d) Os pontos que possuem 2 polos reais e iguais são:

                                                ⎧K = 0 ⇒ σ = 0
                                                ⎨K = 2,8125 ⇒ σ = −7,5
                                                ⎩

                                                 K = 2,88 ⇒ σ = −12

    K = 0 é um sistema degenerado e não funciona em malha fechada.
    K = 2,8125 tem 2 polos em −7,5 e um polo à esquerda de −12 (entre −30 e −12, em −15).
    K = 2,88 tem 2 polos em −12 e um polo entre −7,5 e −3 (em −6).

Pela posição dos polos mais à direita (mais dominantes), K = 2,8125 tende a ser mais rápido. Na prática,
K = 2,8125 e K = 2,88 são similares.

   Nota do monitor: simulando a resposta ao degrau dos dois sistemas, o tempo de acomodação (2%)
   sai quase igual: ≈ 0,88 s nos dois casos, com sobressinal de cerca de 23%. Isto confirma o
   comentário final do gabarito.
```

### Página 03

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202024.1%20resolucoes.pdf#page=3)

![Degraus para os dois ganhos de Q1d](figuras/resolucoes-fig-02.webp)

```text
                   Resposta ao degrau para K = 2,8125 e K = 2,88

Resolução da questão 2 6,0 pontos

a) Com Gc1 (s) = 1 e H(s) = 1, F T M A(s) = Gc1 (s)G(s)H(s) = G(s): é possível obter tudo de G(s) pelo

diagrama de Bode da FTMA.

A fase foi de 0° a −270°. Cada polo de G(s) contribui com −90°. Logo, G(s) é de 3ª ordem (3 polos).
Como a fase inicia em 0° e a magnitude inicia constante, G(s) não tem polos na origem, logo é tipo 0.

                                             1
                       ess (degrau) =            ,           Kp = lim F T M A(s) = lim G(s) = G(0)
                                          1 + Kp

                                                                            s→0           s→0

Pelo gráfico, ∣G(0)∣dB = −20 dB, ou seja, G(0) = 10−20/20 = 0,1. Assim, Kp = 0,1 e:

                                                              1
                                     ess (degrau) =                = 0,9091 ⇒ 90,91%
                                                           1 + 0,1

Como o diagrama não cruza 0 dB, a fase pode ir ao infinito. Logo, M F = +∞ . Na fase de −180°, a

frequência é 53 Hz. A magnitude está em −61,7 dB. Logo, M G = +61,7 dB .
```

### Página 04

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202024.1%20resolucoes.pdf#page=4)

![Bode original](figuras/resolucoes-fig-03.webp)

```text
                   FTMA original (Figura 2)

b) Troca-se Gc1 = 1 por Gc2 (s) = Kp , de forma que M F = +60°:

   M F = 180° + ∠F T M A(jω) ω                                           = 60° ⇒ ∠F T M A(jω) ω                                        = −120° ⇒ ∠G(jω) ω
                                                                                                                                                                           = −120°
                                                      pass
                                                                                                                        pass
                                                                                                                                                            pass

Este ponto no diagrama corresponde a fpass = 10,8 Hz, com magnitude −38,4 dB.

Para fpass = 10,8 Hz ser a frequência de passagem, a magnitude de F T M A(jω) deve valer 0 dB. Com

F T M A(s) = Kp G(s):

      ∣F T M A(jω)∣dB = ∣Kp ∣dB + ∣G(jω)∣dB = 0 ⇒ ∣Kp ∣dB = −∣G(jω)∣dB = −(−38,4) = +38,4 dB

                              Kp = 1038,4/20 ⇒ Kp = 83,1764
                                                                                                                e         fpass = 10,8 Hz
```

### Página 05

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202024.1%20resolucoes.pdf#page=5)

![Bode com P](figuras/resolucoes-fig-04.webp)

```text
                                Item b: Kp = 83,18 (MF = 60°)

c) Troca-se Gc1 = 1 por Gc3 (s) = Ki /s, de forma que M F = +60°:

                                                M F = 60° ⇒ ∠F T M A(jω) ω                                                            = −120°
                                                                                                                       pass

                                                                        Ki                      Ki
                                          F T M A(s) =                     G(s) ⇒ F T M A(jω) =

                                                                                                   G(jω)

                                                                        s                       jω
                                                          Ki
                                  ∠F T M A(jω) = ∠           + ∠G(jω) ⇒ ∠G(jω) = ∠F T M A(jω) + 90°

                                                          jω
                                                     −90°

Em ωpass , ∠F T M A(jω) deve ser −120°, logo:

                                                    ∠G(jω) ωpass = −120° + 90° = −30°

Obtendo ωpass de ∠G(jω) = −30°, tem-se fpass = 0,802 Hz, com ωpass = 2πfpass .

fpass só será 0,802 Hz se a magnitude de F T M A for 0 dB nesta frequência. Assim:

                                               ∣F T M A(jω)∣dB = ∣Ki ∣dB − ∣jω∣dB + ∣G(jω)∣dB

Em ωpass = 2π ⋅ 0,802:

     ∣F T M A(jω)∣dB = 0 dB,                       ∣G(jω)∣dB = −21 dB,                                            ∣jω∣dB = 20 log10 (2π ⋅ 0,802) = 14,05 dB

          ∣Ki ∣dB = 0 + 14,05 − (−21) = 35,05 dB ⇒ Ki = 1035,05/20 = 56,56
                                                                                                                                                                  e       fpass = 0,802 Hz
```

### Página 06

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202024.1%20resolucoes.pdf#page=6)

![Bode com I](figuras/resolucoes-fig-05.webp)

```text
                      Item c: Ki = 56,56 (MF = 60°)

                                                                  Kp (s + z)
d) Troca-se Gc1 = 1 por Gc4 (s) =                                            , com z = 6π e fpass = 3 Hz. Achar Kp e M F .

                                                                       s
                                                                                                       Kp (s + 6π)
                                                                                F T M A(s) =

                                                                                                                   G(s)

                                                                                                            s
          ∠F T M A(jω) = ∠Kp + ∠(jω + 6π) − ∠(jω) + ∠G(jω) = ∠(jω + 6π) + ∠G(jω) − 90°

                                          0                                                          90°

Em ω = 2π ⋅ 3 = 6π :

                   ∠(j6π + 6π) = +45°,                                           ∠G(jω) ω=2π⋅3 = −75° (olhando o diagrama de Bode)

       ∠F T M A(jω) ω=2π⋅3 = 45° − 75° − 90° = −120° ⇒ M F = 180° − 120° = +60° (estaˊvel)

Para fpass = 3 Hz, a magnitude nesta frequência deve ser 0 dB:

                    ∣F T M A(jω)∣dB = ∣Kp ∣dB + ∣jω + 6π∣dB − ∣jω∣dB + ∣G(jω)∣dB
                                                                                                                                                                                     = 0 dB
                                                                                                                                                                    ω=2π⋅3

    ∣j6π + 6π∣dB = 20 log10 ( (6π)2 + (6π)2 ) = +28,52 dB,

                                                                                                                                                ∣j6π∣dB = 20 log10 (6π) = +25,51 dB

                                 ∣G(j6π)∣dB = −26,7 dB (olhando o diagrama de Bode)

                               0 = ∣Kp ∣dB + 28,52 − 25,51 − 26,7 ⇒ ∣Kp ∣dB = +23,69 dB

                                                        Kp = 1023,69/20 = 15,29
                                                                                                                               e   M F = +60°
```

### Página 07

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202024.1%20resolucoes.pdf#page=7)

![Bode com PI](figuras/resolucoes-fig-06.webp)

![Degraus com P, I e PI](figuras/resolucoes-fig-07.webp)

```text
                      Item d: PI com zero em −6π e Kp = 15,29

Qual é o mais rápido entre os que zeram o erro ao degrau? Os sistemas com erro nulo ao degrau são
os de controle I e PI:

    (c) integral: fpass = 0,802 Hz, mais lento;

    (d) PI: fpass = 3 Hz, mais rápido.

Para um sistema sem zeros, o tempo de acomodação Ts diminui quando a frequência de passagem

aumenta. Assim, o PI é mais rápido que o integral, mantendo a mesma margem de fase.

                      Respostas ao degrau em malha fechada: P × I × PI
```
