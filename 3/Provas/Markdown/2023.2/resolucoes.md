# EL466 · 3ª unidade · 2023.2 · Resoluções

[PDF original (8 páginas)](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202023.2%20resolucoes.pdf) · [Questões do semestre](questoes.md) · [Índice de provas](../README.md)

## Q1 · P e PI por LGR (pp. 1–5)

- **a.** $K=-({\sigma+1{,}5})^2/(\sigma+2)$. O ponto de ganho não nulo é $\sigma=-2{,}5$, $K=2$.
- **b.** Com o PI, $K=-s(s+1{,}5)^2/[(s+2)(s+z)]$. A condição $K'(-5)=0$ dá $z=125/46\approx2{,}7174$, $K=161/18\approx8{,}9444$.
- **c.** No PI, o polo perto de $-1{,}94$ quase cancela o zero em $-2$. A simulação da p. 3 indica $T_s(2\%)\approx1{,}10$ s para P e $0{,}96$ s para PI.
- **d.** Para $M_p=5\%$, $\zeta\approx0{,}6901$. A aproximação $T_s\approx3{,}716/(\zeta\omega_n)$ leva a $s_d=-3{,}716\pm j3{,}897$. Pela fase, o zero do PI acrescenta $79{,}12^\circ$ no polo superior, com $z\approx4{,}4649$. Pelo módulo, $K\approx6{,}4044$.

## Q2 · Projeto por Bode (pp. 5–8)

- **a.** Para MF de 30°, ache $-150^\circ$ na planta. A leitura é $f_c=54{,}2$ Hz e $-13{,}2$ dB, então $K_p\approx4{,}57$.
- **b.** Ganho DC do laço $\approx0{,}4571$, logo $e_{ss}\approx0{,}6863$.
- **c.** Para o I e MF de 60°, leia $\angle G=-30^\circ$ em $25{,}5$ Hz e $-18{,}1$ dB. Use $K_i=2\pi f_c\,10^{18{,}1/20}\approx1287$.
- **d.** Em 50 Hz, $z=100\pi/\sqrt{3}$ produz $\arctan(\sqrt{3})=60^\circ$. Somando $-120^\circ$ da planta e $-90^\circ$ do polo na origem, a fase total é $-150^\circ$, a MF é 30° e o sistema é estável no caso da prova.

## Texto extraído por página

O texto preserva a ordem das páginas. Confira no PDF as frações, os radicais, os expoentes e os símbolos que apareçam deslocados na extração.

### Página 01

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202023.2%20resolucoes.pdf#page=1)

![LGR com P](figuras/resolucoes-fig-01.webp)

```text
EL466 · ENGENHARIA DE CONTROLE 2 · UFPE/CTG/DEE

Prova da 3ª Unidade, 2023.2 · Resoluções
Aplicada em 20/03/2024 · 2 questões · 2 resoluções

Resolução da questão 1 5,0 pontos

a) Com o controlador P:

                                                                    Kp (s + 2)
                                                Kp G(s)H(s) =                  = −1,               Kp > 0

                                                                    (s + 1,5)2

Fazendo s = σ :

                                                                            (σ + 1,5)2
                                                            Kp = −
                                                                              σ+2

                   dKp        2(σ + 1,5)(σ + 2) − (σ + 1,5)2
                       =0 ⇒ −                                = 0 ⇒ σ 2 + 4σ + 3,75 = 0

                                         (σ + 2)2

                    dσ

                                       {
                                           σ1 = −2,5 ⇒ K1 = 2

                                           σ2 = −1,5 ⇒ K2 = 0 (inıˊcio do ramo, desprezar)

Neste LGR aparecem 2 polos em −2,5, com ganho Kp = 2 . Para esboçar:

    Polos: −1,5; −1,5. Zeros: −2; ∞.

    2 ramos com simetria horizontal e 1 assíntota em 180°.

                   LGR com P

                                Kp (s + z)
b) Com o PI, Gc (s) =                      :

                                     s
                                                                Kp (s + z)(s + 2)
                                 Kp Gc (s)G(s)H(s) =                              = −1,                  Kp > 0
                                                                   s(s + 1,5)2
```

### Página 02

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202023.2%20resolucoes.pdf#page=2)

![LGR com PI e polo duplo em −5](figuras/resolucoes-fig-02.webp)

```text
Fazendo s = σ :

                                                 σ(σ + 1,5)2      σ 3 + 3σ 2 + 2,25σ
                                      Kp = −                   =− 2
                                                (σ + z)(σ + 2)   σ + (2 + z)σ + 2z

                         dKp
                             = 0 ⇒ σ 4 + (4 + 2z)σ 3 + (9z + 3,75)σ 2 + 12z σ + 4,5z = 0

                          dσ
O par de polos reais e iguais deve ter o dobro da distância ao eixo jω do par da letra (a), ou seja, em
σ = 2 × (−2,5) = −5. Forçando que σ = −5 seja um ponto de entrada e saída:

                                                                              161    875      125
       625 − 125(4 + 2z) + 25(9z + 3,75) − 60z + 4,5z = 0 ⇒                       z=     ⇒ z=     = 2,7174
                                                                               2      4        46

Substituindo z e σ = −5 em Kp :

                                                              161
                                                     Kp =         = 8,9444
                                                               18

           Kp (s + 2,7174)(s + 2)
A FTMA fica                         = −1, com polos em −1,5; −1,5; 0 e zeros em −2; −2,7174; ∞: 3

                 s(s + 1,5)2

ramos com simetria horizontal e assíntota em 180°.

                   LGR com o PI de polo duplo em −5

c) Comparando as posições em malha fechada:

    Letra (a): 2 polos em −2,5 e 1 zero em −2.

    Letra (b): 2 polos em −5, 1 polo próximo de −2, 1 zero em −2 e 1 zero em −2,7174.

Como há 2 zeros influenciando ambos os sistemas e um par polo-zero quase cancelado na letra (b) (o polo
em ≈ −1,94 com o zero em −2), é possível avaliar o tempo de acomodação pela posição do par de polos
iguais. Assim, a letra (b) tem menor Ts , porque seu par de polos está mais afastado do eixo jω (−5 contra

−2,5).
```

### Página 03

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202023.2%20resolucoes.pdf#page=3)

![Degraus com P e PI](figuras/resolucoes-fig-03.webp)

```text
Os tempos de acomodação reais (gabarito): letra (a) cerca de 1 s; letra (b) cerca de 0,9 s.

   Nota do monitor: na simulação da resposta ao degrau, o critério de 2% dá Ts ≈ 1,10 s na letra (a) e

   Ts ≈ 0,96 s na letra (b). A conclusão (a letra (b) é mais rápida) é a mesma.

                   Resposta ao degrau: P (item a) × PI (item b)

d) Par de polos complexos conjugados com Mp = 5% e Ts (2%) = 1 s:

                                                               ∣ln(Mp /100)∣
                                             ζ=                                                      = 0,6901

                                                              π 2 + ln2 (Mp /100)

                                             3,716              3,716
                              Ts (2%) =            = 1 ⇒ ωn =            = 5,3847 rad/s
                                                              0,6901 ⋅ 1

                                              ζωn

Polos de MF desejados:

                                         −ζωn ± jωn
                                                                   1 − ζ 2 ⇒ −3,7160 ± j3,8969

                      Kp (s + z)
Projetar Gc (s) =                de forma que o LGR tenha o par de polos acima. Regra de refinamento 4

                           s
(condição de ângulo):

                                                          Kp (s + z)(s + 2)
                                                                            = −1

                                                             s(s + 1,5)2
```

### Página 04

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202023.2%20resolucoes.pdf#page=4)

![Construção angular no polo complexo](figuras/resolucoes-fig-04.webp)

```text
                         Regra do ângulo no polo desejado

                                                     −θ1 − θ2 − θ3 + θ4 + θ5 = (2n + 1)180°

Com θ1 do polo em 0, θ2 = θ3 do polo duplo em −1,5, θ4 do zero em −2 e θ5 do zero em −z . Os ângulos

de polos e zeros à direita do ponto −3,7160 ficam no 2º quadrante (180° − arctg):

             3,8969                  3,8969                 3,8969                3,8969
 −tg−1 (             ) − 2 tg−1 (              ) + tg−1 (            ) + tg−1 (            ) = (2n + 1)180°
             −3,7160              1,5 − 3,7160            2 − 3,7160            z − 3,7160

Resolvendo, θ5 = 79,1226°:

                       3,8969                                    3,8969
                                = tg(79,1226°) ⇒ z = 3,7160 +              ⇒ z = 4,4649
                     z − 3,7160                               tg(79,1226°)

Pela condição de módulo no ponto s = −3,7160 + j3,8969:

                           −s(s + 1,5)2
               Kp =                                                                       = 6,4044 − j6 ⋅ 10−16 ⇒ Kp = 6,4044
                          (s + z)(s + 2)

                                                 s=−3,7160+j3,8969, z=4,4649

                                                                               6,4044 (s + 4,4649)
                                                            Gc (s) =

                                                                                        s
```

### Página 05

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202023.2%20resolucoes.pdf#page=5)

![LGR com PI para Mp = 5% e Ts = 1 s](figuras/resolucoes-fig-05.webp)

```text
                       LGR com o PI de Mp = 5% e Ts = 1 s

Resolução da questão 2 5,0 pontos

A FTMA com o controlador P inicializado em Kp = 1 é F T M A(s) = Gc (s)G(s)H(s) = G(s), já que

Gc = 1 e H = 1. Esta é a FTMA mostrada no diagrama de Bode da Figura 2.

a) Com o novo ganho, F T M Anova (s) = Kp G(s), para M F = 30°. Como Kp não altera a fase,

∠F T M Anova (jω) = ∠G(jω):

                                 M F = 180° + ∠G(jω) = 30° ⇒ ∠G(jω) = −150°

Olhando o gráfico, obtém-se:

                                        f0 dB = 54,2 Hz

                                                                                e ∣G(jω)∣ = −13,2 dB

Para f0 dB ser a frequência de passagem por 0 dB, o ganho precisa tornar a magnitude nula:

                       ∣F T M Anova (jω)∣dB = ∣Kp ∣dB + ∣G(jω)∣dB = 0 dB ⇒ ∣Kp ∣dB = +13,2 dB

                                                      Kp = 1013,2/20 = 4,5709
```

### Página 06

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202023.2%20resolucoes.pdf#page=6)

![Bode com P](figuras/resolucoes-fig-06.webp)

```text
                   Item a: Kp = 4,57 (MF = 30°)

b) O ganho da nova FTMA na frequência nula:

     ∣F T M A(0)∣dB = ∣Kp ∣dB + ∣G(0)∣dB = 13,2 − 20 = −6,8 dB ⇒ F T M A(0) = 10−6,8/20 = 0,4571

O sistema é tipo 0, com Kp′ = lims→0 F T M A(s) = 0,4571:

                                                                              1          1
                                                           ess =                ′
                                                                                  =            ⇒ ess = 0,6863
                                                                           1 + Kp   1 + 0,4571

                                           Ki
c) Com F T M Anova (s) =                      G(s) e M F = 60°:

                                           s
                     M F = 180° + ∠F T M Anova (jω) = 60° ⇒ ∠F T M Anova (jω) = −120°

                                                                                            Ki
                       ∠F T M Anova (jω) = ∠                                                   + ∠G(jω) = −120° ⇒ ∠G(jω) = −30°

                                                                                            jω
                                                                                           −90°

Olhando o gráfico:

                                                               f0 dB = 25,5 Hz                                                       e ∣G(jω)∣ = −18,1 dB

Achando Ki :

                      ∣F T M Anova (jω)∣dB = ∣Ki ∣dB − ∣jω∣dB + ∣G(jω)∣dB ,
                                                                                                                                                                             ω = 2π ⋅ 25,5

Para 25,5 Hz ser a frequência de passagem, ∣F T M Anova ∣dB = 0 dB:

               0 = ∣Ki ∣dB − 20 log10 (2π ⋅ 25,5) − 18,1 ⇒ ∣Ki ∣dB = 18,1 + 44,0944 = 62,1944 dB

                                                                                       Ki = 1062,1944/20 = 1287,4
```

### Página 07

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202023.2%20resolucoes.pdf#page=7)

![Bode com I](figuras/resolucoes-fig-07.webp)

```text
                   Item c: controlador integral Ki = 1287

                                Kp (s + z)
d) Com F T M Anova (s) =                   G(s), f0 dB = 50 Hz, Kp = 3,236 e −z = −100π/ 3:

                                     s
                                                                    1
                     ∠F T M Anova (jω) = ∠(jω + z) + ∠
                                                                      + ∠G(jω) = ∠(jω + z) − 210°

                                                                   jω
                                                                                     −120°
                                                                 −90°

                                                           2π ⋅ 50
                            ∠(jω + z) = tg−1 ( ) = tg−1 (          ) = tg−1 ( 3) = 60°
                                              ω
                                                          100π/ 3

                                              z

          ∠F T M Anova (jω) = −150° ⇒ M F = 180° + ∠F T M Anova (jω) = +30°

                                                                                                             ⇒ estaˊvel
```

### Página 08

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202023.2%20resolucoes.pdf#page=8)

![Bode com PI](figuras/resolucoes-fig-08.webp)

```text
Item d: PI com ganho 3,236 e zero em −100π/√3
```
