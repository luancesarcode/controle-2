# EL466 · 3ª unidade · 2025.2 · Resoluções

[PDF original (7 páginas)](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202025.2%20resolucoes.pdf) · [Questões do semestre](questoes.md) · [Índice de provas](../README.md)

## Q1 · LGR para ganhos positivos e negativos (pp. 1–3)

- **a.** Absorvendo o sinal negativo da planta, $K_{\rm PI}>0$ leva à regra de 0°. O ramo da origem avança no eixo positivo, logo a malha é instável.
- **b.** Para $K_{\rm PI}<0$, use $k=-K_{\rm PI}>0$ e a regra de 180°. Os ramos ficam no semiplano esquerdo, com centro $-5$ e assíntotas verticais.
- **c.** Equilibrando a parte real dos três polos, a soma $-20$ leva a $s_{\rm real}=-20/3$ e $K_{\rm PI}\approx-0{,}1444$. A resolução mostra $T_s(2\%)\approx394$ ms via simulação para o ganho arredondado $K_{\rm PI}=-0{,}14$. Essa escolha é uma estimativa baseada nas partes reais dos polos.

## Q2 · Ziegler–Nichols (pp. 3–4)

A planta tem numerador 5 para ter $G(0)=2$. Com P, $\Delta=s^3+3s^2+3{,}25s+2{,}5+5K$. Routh fornece $5K_{\rm cr}=7{,}25$, portanto $K_{\rm cr}=1{,}45$. O polinômio auxiliar é $3s^2+9{,}75$, então $\omega_{\rm cr}=\sqrt{3{,}25}$ rad/s e $P_{\rm cr}\approx3{,}4853$ s. O PID tem $K_p=0{,}87$, $K_i\approx0{,}4992$ e $K_d\approx0{,}3790$. A nota da p. 4 corrige tanto o ganho do laço usado como ganho do controlador quanto a divisão pelo coeficiente 3 no polinômio auxiliar.

## Q3 · Projeto por Bode (pp. 4–7)

- **a.** Tipo 0, 2ª ordem, $G(0)\approx9{,}23$ pelo patamar de 19,3 dB.
- **b.** A FTMA1 tem $f_c\approx5{,}85$ Hz, MF de $61{,}4^\circ$ e MG infinita. A FTMA2 tem $f_c\approx0{,}94$ Hz, MF de $33{,}5^\circ$ e MG de $15{,}5$ dB. FTMA1 apresenta margens maiores e passagem mais alta.
- **c.** Sobre a FTMA2, coloque $z=\omega_c$ para somar $45^\circ$. Para MF de $61{,}4^\circ$, a fase exata de referência da FTMA2 é $-163{,}6^\circ$ (a leitura na resolução aparece como $-163{,}3^\circ$). A escolha de $1{,}52$ Hz dá $z\approx9{,}55$ rad/s e $K\approx0{,}169$.
- **d.** O zero duplo soma $90^\circ$ com $z=\omega_c$. Na FTMA2, a fase-alvo é $-208{,}6^\circ$. O ajuste dá $f_c\approx5{,}79$ Hz, $z\approx36{,}38$ rad/s e $K\approx0{,}0136$. A passagem supera a do PI e se aproxima da do P. O PID mantém erro nulo ao degrau na malha estável.

## Texto extraído por página

O texto preserva a ordem das páginas. Confira no PDF as frações, os radicais, os expoentes e os símbolos que apareçam deslocados na extração.

### Página 01

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202025.2%20resolucoes.pdf#page=1)

![LGR com ganho positivo do PI](figuras/resolucoes-fig-01.webp)

```text
EL466 · ENGENHARIA DE CONTROLE 2 · UFPE/CTG/DEE

Prova da 3ª Unidade, 2025.2 · Resoluções
Aplicada em 17/12/2025 · 3 questões · 3 resoluções

Resolução da questão 1 3,0 pontos

                                                        Kpi (s + 10)      −500             −500Kpi (s + 10)
               F T M A(s) = Gc (s)G(s) =                             ⋅ 2            =                             = −1

                                                                      s + 20s + 125   s(s + 10 + j5)(s + 10 − j5)

                                                              s

a) Kpi > 0: o sinal negativo do ganho estático passa para o outro lado da equação:

                                                                500Kpi (s + 10)
                                                                                      = +1

                                                          s(s + 10 + j5)(s + 10 − j5)

Como o lado direito é +1, vale a regra do ângulo de n ⋅ 360° (e não (2n + 1) ⋅ 180°), isto é, o LGR de 0° (ou
"complementar").

    Polos: 0; −10 + 5j ; −10 − 5j (3 ramos simétricos).

    Zeros: −10; ∞; ∞ (2 assíntotas).

                                            ∑p − ∑z    −20 − (−10)
                                     σa =            =             = −5 ,                                          θa = 0°; 180°
                                             np − nz      3−1

Segmentos do eixo real: com a regra de 0°, pertencem ao LGR os pontos com um número par de polos e zeros
reais à direita, ou seja, (0, +∞) e (−∞, −10).

                     LGR com Kpi > 0 (LGR de 0°)

O polo da origem caminha para +∞ pelo eixo real positivo. Logo o sistema é instável para todo Kpi > 0.

                            ′ com K ′ > 0:
b) Kpi < 0: escreva Kpi = −Kpi

                                   pi

                                      ′ )(s + 10)
                                500(−Kpi                                                              ′ (s + 10)
                                                                                                  500Kpi
                                                                               = +1 ⇒                                                  = −1

                        s(s + 10 + j5)(s + 10 − j5)                                        s(s + 10 + j5)(s + 10 − j5)
```

### Página 02

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202025.2%20resolucoes.pdf#page=2)

![LGR com ganho negativo do PI](figuras/resolucoes-fig-02.webp)

```text
Vale a regra do ângulo de (2n + 1) ⋅ 180° (LGR tradicional). Mesmos polos e zeros de malha aberta e mesmo
σa = −5, mas agora:

                                    θa = 90°; 270° (assıˊntotas verticais em σa = −5)

O ramo da origem anda pelo eixo real até o zero em −10 (segmento [−10, 0]) e os polos complexos sobem e
descem pelas assíntotas.

                   LGR com Kpi < 0 (LGR tradicional em K = −Kpi)

Os 3 ramos ficam no semiplano esquerdo para todo Kpi < 0, portanto o sistema é estável para todo Kpi < 0.

c) Só o LGR com Kpi < 0 é estável. Nele, conforme Kpi fica mais negativo, o polo real se move para a esquerda

(mais rápido) e o par complexo conjugado se move para a direita (mais lento). O melhor ponto de projeto, que dá o
menor Ts , é quando os 3 polos têm a mesma parte real, sendo um deles real e os outros dois complexos

conjugados.

Isso ocorre para Kpi ≈ −0,14, com a equação característica

                                s3 + 20s2 + 195s + 700 = 0 ⇒ s ≈ −6,55; −6,73 ± j7,85

Os três polos têm parte real ≈ −6,6. Simulando o degrau, o resultado é Ts ≈ 394 ms (critério de 2%).
```

### Página 03

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202025.2%20resolucoes.pdf#page=3)

![Degrau com K_PI = −0,14](figuras/resolucoes-fig-03.webp)

```text
                    Resposta ao degrau com Kpi = −0,14

   Nota do monitor: impondo a mesma parte real exatamente, a soma dos polos (−20) dá σ = −20/3 = −6,67 e
   Kpi = −0,1444. O gabarito arredonda para −6,6 e Kpi = −0,14.

Resolução da questão 2 2,0 pontos
                                            K                           K
                   G(s) =                                     = 3                    ,                                                  G(0) = 2
                            (s + 2)(s + 0,5 + j)(s + 0,5 − j)  s + 3s2 + 3,25s + 2,5

                                    K                                                                                         5
                        G(0) =          =2 ⇒ K=5                                       ⇒                   G(s) =
                                    2,5                                                                             s3 + 3s2 + 3,25s + 2,5

Método de malha fechada: faça Ki = Kd = 0 e Kp =
                                                0 (controlador proporcional).

                                          5Kp
               F T M F (s) =                                                                   ⇒ Δ(s) = s3 + 3s2 + 3,25s + (2,5 + 5Kp ) = 0

                                3    2
                               s + 3s + 3,25s + 2,5 + 5Kp

  s3                           1                                                                                                           3,25

  s2                           3                                                                                                           2,5 + 5Kp

                               3 ⋅ 3,25 − (2,5 + 5Kp )   7,25 − 5Kp
  s1                                                   =                                                                                   0

                                          3                   3

  s0                           2,5 + 5Kp

A linha s1 se anula quando 5Kp = 7,25, gerando um par de polos simétricos sobre o eixo jω :

                                                                                   7,25
                                                                  Kcr =                 = 1,45
                                                                                    5

Polinômio auxiliar (linha s2 ):

P (s) = 3s2 + (2,5 + 7,25) = 3s2 + 9,75 = 0 ⇒ s2 = −3,25 ⇒ s = ±j                                                      3,25 ⇒ ωcr =
                                                                                                                                           3,25 = 1,8028 rad/s
```

### Página 04

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202025.2%20resolucoes.pdf#page=4)

![LGR da planta com ganho crítico](figuras/resolucoes-fig-04.webp)

```text
                                                                               2π                                  2π
                                                                 Pcr =             =                                    = 3,4853 s
                                                                                                                   3,25

                                                                               ωcr

Conferência: com 5Kp = 7,25, Δ(s) = s3 + 3s2 + 3,25s + 9,75 = (s + 3)(s2 + 3,25), de polos −3 e ±j 3,25.

                        LGR da planta com ganho Kp (ganho crítico)

PID (Tabela 1):

                                                                                                        Pcr                                                                 Pcr
                             Kp = 0,6Kcr = 0,87,                               Ti =                         = 1,7426 s,                                     Td =                = 0,4357 s

                                                                                                         2                                                                   8

                                                                                Kp
                                         Kp = 0,87 ,              Ki =             = 0,4992 ,                                                     Kd = Kp Td = 0,3790

                                                                                Ti

                                                                                                                    0,4992
                                                            GP ID (s) = 0,87 +
                                                                                                                           + 0,3790 s

                                                                                                                       s

   Nota do monitor: o gabarito manuscrito traz Kcr = 7,25 e ωcr =                                                                                 9,75, e com isso Kp = 4,35, Ki = 4,3236 e

   Kd = 1,0941. Há dois deslizes: 7,25 é o ganho total do laço 5Kp (o ganho 5 da planta ficou de fora, então

   Kcr         = 7,25/5 = 1,45), e o polinômio auxiliar 3s2 + 9,75 = 0 dá s2 = −3,25 e não −9,75 (faltou dividir por 3).
   Os valores acima foram conferidos pelos polos de malha fechada −3 e ±j 3,25.

Resolução da questão 3 5,0 pontos

FTMA1: Gc (s) = 1 (ganho K = 1), H(s) = 1, logo F T M A1 (s) = G(s). FTMA2: Gc (s) = 1/s, H(s) = 1, logo

F T M A2 (s) = G(s)/s.

a) A FTMA1 começa em 0° e termina em −180°. Logo não possui polo na origem: tipo 0. A variação de −180°
equivale a 2 polos: np − nz = 2, e como G(s) não tem zeros, nz = 0 e np = 2: planta de 2ª ordem.

O ganho estático G(0) é obtido em baixa frequência (f = 10−2 Hz):

                                                  ∣G(jω)∣dB ≈ 19,3 dB ⇒ G(0) ≈ 1019,3/20 = 9,2257

(pode-se aproximar 20 dB, ou seja, G(0) ≈ 10).
```

### Página 05

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202025.2%20resolucoes.pdf#page=5)

![Bode inicial das duas FTMAs](figuras/resolucoes-fig-05.webp)

```text
                     Bode das FTMAs (Figura 2)

b) FTMA1: a magnitude cruza 0 dB em fpass = 5,85 Hz, com fase Φ = −118,6°:

                                                  M F = 180° + Φ = 61,4° (estaˊvel)

A fase tende a −180° sem nunca chegar nela, ou seja, ∣F T M A1 ∣dB → −∞ e M G = +∞ (estável).

FTMA2: 0 dB em fpass = 0,94 Hz, com Φ = −146,5°:

                                             M F = 180° − 146,5° = 33,5° (estaˊvel)

Em −180°, ∣F T M A2 ∣dB = −15,5 dB, logo M G = 0 − (−15,5) = +15,5 dB (estável).

Mais estável: a FTMA1, pois tem M F maior (61,4° contra 33,5°) e M G = +∞, sem limitação na escolha da
frequência de passagem; porém uma planta de 2ª ordem tende a ter resposta oscilatória.

Mais rápida: a FTMA1, pois tem frequência de passagem ≈ 6× maior (5,85 contra 0,94 Hz). Logo a derivada de
subida é mais elevada.

c) Gc3 (s) = K(s + z)/s. Para uma frequência de passagem maior que a da FTMA2, mantendo M F = 61,4° (a da

                                                     (3)                                 (3)                                                   (3)
FTMA1). A melhor estratégia é fazer z = ωpass = 2πfpass , de modo que o zero suba a fase em +45° em fpass .

                                                  F T M A3 (s) = K(s + z) ⋅ F T M A2 (s)

                                     ∣F T M A3 (jω)∣dB = ∣K∣dB + ∣jω + z∣dB + ∣F T M A2 (jω)∣dB

                                           ∠F T M A3 (jω) = ∠(jω + z) + ∠F T M A2 (jω)

         (3)                                                                       (3)
Com ω = ωpass = z , o zero soma +45°. Para M F = 61,4°, precisa-se de ∠F T M A3 (jωpass ) = −118,6°:

                                                       (3)
                                          ∠F T M A2 (jωpass ) = −118,6° − 45° = −163,3°

                                          (3)
No gráfico da FTMA2, essa fase ocorre em fpass = 1,52 Hz , e então
```

### Página 06

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202025.2%20resolucoes.pdf#page=6)

![Bode com PI](figuras/resolucoes-fig-06.webp)

```text
                                                                                            (3)       (3)
                                                                                       z = ωpass = 2πfpass ⇒ z = 9,55 rad/s

Para que 1,52 Hz seja de fato a frequência de passagem, a magnitude precisa ser 0 dB. Do gráfico,
                  (3)
∣F T M A2 (jωpass )∣dB = −7,17 dB:

                                                                              ∣F T M A3 ∣dB = ∣K∣dB + 20 log10 ( 2 ωpass

                                                                                                                    (3)
                                                                                                                         ) − 7,17

                                                                                   0 (desejado)
                                                                                                                                                            +22,61 dB

                                                ∣K∣dB = 0 − 22,61 + 7,17 = −15,44 dB ⇒ K = 10−15,44/20 = 0,169

                                                                                  0,169 (s + 9,55)                                      (3)               (2)
                                                 Gc3 (s) =
                                                                                                   ,                                   fpass = 1,52 Hz > fpass
                                                                                                                                                               = 0,94 Hz ✓

                                                                                          s

                                   Item c: PI 0,169(s + 9,55)/s

d) Gc4 (s) = K(s + z)2 /s. O procedimento é o mesmo, só que o zero duplo aumenta ainda mais a frequência de

passagem.

                                                                                           F T M A4 (s) = K(s + z)2 ⋅ F T M A2 (s)

           ∣F T M A4 ∣dB = ∣K∣dB + ∣(jω + z)2 ∣dB + ∣F T M A2 ∣dB ,
                                                                                                                                                                          ∠F T M A4 = 2∠(jω + z) + ∠F T M A2

                (4)                             (4)
Com z = ωpass = 2πfpass , cada zero soma +45° (total +90°). Para M F = 61,4°:

                                       (4)                                   (4)
                          ∠F T M A4 (jωpass ) = −118,6° = 90° + ∠F T M A2 (jωpass
                                                                                  ) ⇒ ∠F T M A2 = −208,6°

             (4)
No gráfico, fpass = 5,79 Hz e z = 2π ⋅ 5,79 = 36,38 rad/s . Magnitude: ∣F T M A2 ∣dB = −31,1 dB nesta

frequência:

                           0 = ∣K∣dB + 40 log10 ( 2 ωpass
                                                     (4)
                                                          ) − 31,1 ⇒ ∣K∣dB = −37,35 dB ⇒ K = 0,0136

                                                                                    +68,45 dB

                                                                                                                                  0,0136 (s + 36,38)2
                                                                                                      Gc4 (s) =

                                                                                                                                           s
```

### Página 07

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202025.2%20resolucoes.pdf#page=7)

![Bode com PID](figuras/resolucoes-fig-07.webp)

```text
                   (4)                  (1)
Comparação: fpass = 5,79 Hz ≈ fpass = 5,85 Hz. O PID consegue manter a dinâmica (velocidade) do sistema

original da FTMA1 e do PI, só que com a vantagem de erro nulo ao degrau.

                   Item d: PID 0,0136(s + 36,38)²/s
```
