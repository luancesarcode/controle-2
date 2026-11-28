# EL466 · 3ª unidade · 2025.1 · Resoluções

[PDF original (7 páginas)](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202025.1%20resolucoes.pdf) · [Questões do semestre](questoes.md) · [Índice de provas](../README.md)

## Q1 · Ziegler–Nichols e LGR (pp. 1–3)

- **a.** O gabarito usa método de malha fechada e a função $G(s)=13/[(s+2)(s^2+3s+3{,}25)]$, derivada dos polos escritos e de $G(0)=2$. Segundo a nota da p. 1, a Figura 1 foi produzida para polos $-0{,}5\pm j$ em vez de $-1{,}5\pm j$. Para reproduzir os resultados numéricos da resolução, use os polos escritos no enunciado.
- **b.** Com ganho P $K$, $\Delta=s^3+5s^2+9{,}25s+6{,}5+13K$. Na fronteira de Routh, $K_{\rm cr}=39{,}75/13\approx3{,}0577$, $\omega_{\rm cr}=\sqrt{9{,}25}$ rad/s, $P_{\rm cr}\approx2{,}0659$ s. O PID tem $K_p\approx1{,}8346$, $K_i\approx1{,}7761$, $K_d\approx0{,}4738$.
- **c.** Escreva $G_c\approx K(s+1{,}936)^2/s$, agora com $K$ livre. Polos $0,-2,-1{,}5\pm j$, zero duplo em $-1{,}936$ e centro em $-0{,}564$. Assíntotas de 90° e 270° para $K>0$, de 0° e 180° para $K<0$. No segundo caso, o ramo da origem vai para a direita e desestabiliza o sistema.

## Q2 · Projeto por Bode (pp. 3–7)

- **a.** Tipo 0, 3ª ordem, $G(0)\approx0{,}1$, $e_{ss}\approx0{,}91$ ao degrau unitário. MG de cerca de $61{,}7$ dB em 53 Hz, sem passagem por 0 dB (MF indicada como $\infty$).
- **b.** $f_c=10{,}8$ Hz, $K\approx83{,}17$ para P.
- **c.** $f_c=0{,}802$ Hz, $K\approx56{,}54$ para I.
- **d.** Cada zero dá $+45^\circ$ na frequência em que $z=\omega_c$; o integrador dá $-90^\circ$. Então a fase total coincide com a da planta nesse ponto. A passagem desejada é a mesma do P, $10{,}8$ Hz, e $z\approx67{,}86$ rad/s.

## Texto extraído por página

O texto preserva a ordem das páginas. Confira no PDF as frações, os radicais, os expoentes e os símbolos que apareçam deslocados na extração.

### Página 01

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202025.1%20resolucoes.pdf#page=1)

```text
EL466 · ENGENHARIA DE CONTROLE 2 · UFPE/CTG/DEE

Prova da 3ª Unidade, 2025.1 · Resoluções
Aplicada em 15/08/2025 · 2 questões · 2 resoluções

Resolução da questão 1 4,5 pontos

G(s): 3ª ordem, sem zeros, polos em −2 e −1,5 ± j , G(0) = 2.

                                                     K                              K
                        G(s) =                                         =
                                     (s + 2)(s + 1,5 + j)(s + 1,5 − j)   (s + 2)(s + 3s + 3,25)
                                                                                  2

                                     K                                                                           13
                G(0) = 2 ⇒               = 2 ⇒ K = 13                         ⇒           G(s) =
                                     6,5                                                               (s + 2)(s2 + 3s + 3,25)

a) Note que a resposta ao degrau do processo é oscilatória. Além disso, a planta tem polos complexos
conjugados dominantes. Isso impede a aplicação do método de malha aberta de Ziegler-Nichols, que exige
uma resposta em S (sem oscilação). Além disso, por ser de 3ª ordem, ao aplicar um ganho K e fechar a
malha haverá um ganho crítico, favorecendo o método de malha fechada, que é o escolhido.

   Nota do monitor: a Figura 1 impressa na prova mostra uma resposta com pico de ≈ 2,34 em t ≈ 3,7 s,
   que é a da planta com polos em −2 e −0,5 ± j (a mesma da prova da 2ª unidade de 2024.1). Com os
   polos do enunciado, −1,5 ± j , a resposta quase não oscila (pico de 2,005). O gabarito usa o enunciado
   (−1,5 ± j ) e a conclusão, malha fechada, vale nos dois casos.

b) Malha fechada com ganho K (controlador proporcional):

                                       13K
        F T M F (s) =                                   ⇒ Δ(s) = s3 + 5s2 + 9,25s + (6,5 + 13K) = 0
                          (s + 2)(s2 + 3s + 3,25) + 13K

Ganho crítico, pelo critério de Routh-Hurwitz (a linha s1 se anula):

                                                                                              39,75
                              5 × 9,25 = 1 × (6,5 + 13Kcr ) ⇒ Kcr =                                 = 3,0577
                                                                                               13

Polinômio auxiliar (linha s2 ):

P (s) = 5s2 + (6,5 + 13Kcr ) = 0 ⇒ 5s2 = −46,25 ⇒ s2 = −9,25 ⇒ s1,2 = ±j

                                                                                                                       9,25 ⇒ ωcr =

                                                                                                                                          9,25

                                                      2π                  2π
                                              Pcr =       =                    = 2,0659 s
                                                                          9,25

                                                      ωcr
```

### Página 02

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202025.1%20resolucoes.pdf#page=2)

![LGR da planta e ganho crítico](figuras/resolucoes-fig-01.webp)

```text
                    LGR da planta com ganho K (ganho crítico)

PID (Tabela 2):

                                                                                                               Pcr                                                   Pcr
                     Kp = 0,6Kcr = 1,8346,                                            Ti =                         = 1,0329 s,                                Td =       = 0,2582 s

                                                                                                                2                                                     8

                                                                                              Kp
                                 Kp = 1,8346 ,                              Ki =                 = 1,7761 ,                                   Kd = Kp Td = 0,4738

                                                                                              Ti

c) O PID pode ser escrito com um zero duplo:

                                            Ki          Kd (s + z)2
                   Gc (s) = Kp +               + Kd s =                                                                           com             Kd = 0,4738,                     z = 1,936

                                            s                s
Considerando Kd como incógnita:

                                                                                                                      Kd (s + 1,936)2 ⋅ 13
                         F T M A(s) = Gc (s)G(s)H(s) =                                                                                            = −1

                                                                                                               s(s + 2)(s + 1,5 + j)(s + 1,5 − j)

        Polos: 0; −2; −1,5 + j ; −1,5 − j .
        Zeros: −1,936; −1,936; ∞; ∞ (4 ramos simétricos).

                                                                ∑p − ∑z    −5 − (−1,936 × 2)
                                           σa =                          =                   = −0,564
                                                                 np − nz         4−2

                                                                            θa = {
                                                                                                   90°; 270° Kd > 0

                                                                                                   0°; 180° Kd < 0

Kd > 0: os polos complexos sobem e descem pelas assíntotas verticais em σ = −0,564; os polos reais em 0

e −2 se dirigem ao zero duplo em −1,936.
```

### Página 03

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202025.1%20resolucoes.pdf#page=3)

![LGR com ganho positivo do PID](figuras/resolucoes-fig-02.webp)

![LGR com ganho negativo do PID](figuras/resolucoes-fig-03.webp)

```text
                   LGR do PID com Kd > 0

Kd < 0: os polos complexos se curvam e terminam no zero duplo em −1,936; o polo em −2 vai para −∞

pelo eixo real e o polo da origem vai para +∞ (semiplano direito, portanto o sistema é instável para qualquer
Kd < 0).

                   LGR do PID com Kd < 0

Resolução da questão 2 5,5 pontos

a) Nenhum zero e N polos. Cada polo corresponde a −90°, e −270° são 3 polos: planta de 3ª ordem.
Como a fase começa de 0°, a planta é tipo 0 (sem polos na origem). O tipo 0 tem ess (degrau) =
                                                                                              0, ou seja,

constante:
```

### Página 04

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202025.1%20resolucoes.pdf#page=4)

![Bode original](figuras/resolucoes-fig-04.webp)

```text
                 R                                                                    1⋅K                                           R
    ess =             ,       Kp = lim Gc1 (s)G(s)H(s) = lim                                            ⇒ ess =
               1 + Kp                                                   s→0 (s + p1 )(s + p2 )(s + p3 )                                K

                                     s→0
                                                                                                                               1+

                                                                                                                                    p1 p2 p3

Pelo gráfico, G(0) = 0,1 (−20 dB), logo ess = R/1,1 ≈ 0,91R.

Como o gráfico de magnitude não passa por 0 dB, não tem M F definida (M F = +∞). Ao cruzar −180°, a
frequência é 53 Hz. A magnitude está em −61,7 dB. Logo, a margem de ganho é M G = +61,7 dB em 53

Hz.

                     FTMA original (Figura 2)

b) Gc2 (s) = K (proporcional), M F = +60°:

                     M F = 180° + ∠F T M A(jω) 0 dB = +60° ⇒ ∠F T M A(jω) 0 dB = −120°

Em −120°, a frequência de passagem é fpass = 10,8 Hz . Nesta frequência a magnitude é −38,4 dB. Assim,

K tem que elevar a magnitude em +38,4 dB:

                                    +38,4 = 20 log10 K ⇒ K = 1038,4/20 ⇒ K = 83,17
```

### Página 05

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202025.1%20resolucoes.pdf#page=5)

![Bode com P](figuras/resolucoes-fig-05.webp)

```text
                      Item b: K = 83,17 (MF = 60°)

               K
c) Gc3 (s) =

                 . O polo em 1/s reduz a fase em −90° em toda a faixa de frequências.

               s
                      M F = 180° + ∠F T M A(jω) 0 dB = +60° ⇒ ∠F T M A(jω) 0 dB = −120°

           ∠F T M A(jω) = ∠Gc3 (jω)G(jω) = ∠G(jω) − 90° ⇒ ∠G(jω) 0 dB = −120° + 90° = −30°

Em −30° (Figura 1 da prova, o diagrama de G), a frequência de passagem é 0,802 Hz . A magnitude de G

nesta frequência é ∣G(jω)∣dB = −21 dB.

                                                                                     1
                                           ∣F T M A(jω)∣ = ∣G(jω)∣ ⋅                   ⋅ ∣K∣

                                                                                    jω       f =0,802 Hz

Em dB:

                                                                                         1
                            ∣F T M A(jω)∣dB = ∣G(jω)∣dB +
                                                                                                                           + ∣K∣dB = 0 dB

                                                                                        jω dB
                                                        −21 dB
                                                                           −20 log10 (2π⋅0,802)

               ∣K∣dB = +21 + 20 log10 (2π ⋅ 0,802) = +35,0471 dB ⇒ K = 1035,0471/20 = 56,54
```

### Página 06

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202025.1%20resolucoes.pdf#page=6)

![Bode com I](figuras/resolucoes-fig-06.webp)

```text
                     Item c: K = 56,54 (integral, MF = 60°)

                  K(s + z)2
d) Gc4 (s) =

                            (PID), com z = 2πfpass , em que fpass é a frequência de passagem por 0 dB.

                      s
                                                                                         K(s + z)2
                                         F T M A(s) = Gc4 (s)G(s) =
                                                                                                   G(s)

                                                                                             s
                                                                            K(jω + z)2
                                          ∠F T M A(jω) = ∠                             + ∠G(jω)
                                                                               jω
Considerando ωpass = 2πfpass e z = 2πfpass :

                ∠F T M A(jωpass ) = ∠(j2πfpass + 2πfpass )2 − ∠(j2πfpass ) + ∠G(jωpass ) = ∠G(jωpass )

                                                   2×45°                                 90°

Os dois zeros somam +90° e o polo da origem tira 90°: a fase da FTMA em ωpass é a própria fase da planta.

Se ωpass corresponde a M F = +60°, a frequência de passagem é a mesma da letra (b):

                            ∠F T M A(jωpass ) = ∠G(jωpass ) = −120° ⇒ fpass = 10,8 Hz

                                              z = 2πfpass ⇒ z = 67,86 rad/s
```

### Página 07

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202025.1%20resolucoes.pdf#page=7)

![Bode com PID e zero duplo](figuras/resolucoes-fig-07.webp)

```text
Item d: PID com zero duplo em 2π f_pass
```
