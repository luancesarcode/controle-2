# EL466 · 3ª unidade · 2026.1 · Resoluções

[PDF original (9 páginas)](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202026.1%20resolucoes.pdf) · [Questões do semestre](questoes.md) · [Índice de provas](../README.md)

## Q1 · P, I e PI por LGR (pp. 1–4)

A forma fatorada é $G=-6(s-5)/[(s+5+2j)(s+5-2j)]$. O coeficiente multiplicativo $-6$ tem sinal negativo, e o ganho DC vale $30/29>0$.

- **a.** Com P e malha estável, $e_{ss}=1/[1+30K/29]$. Nenhum $K$ finito dá erro nulo. Para $K=-29/30$, a equação característica tem raiz em zero e o teorema do valor final não fornece um erro finito.
- **b.** Com I, $\Delta=s^3+10s^2+(29-6K)s+30K$. Routh dá estabilidade para $0<K<29/9$. O laço estável é tipo 1. Tirando o sinal negativo da planta para o outro lado, o LGR para $K>0$ exige 0°. Em $s_d=-2+j0{,}625$, a soma é aproximadamente $-4{,}31^\circ$, logo o alvo não pertence ao LGR. Para $K<0$, há um polo real positivo e o erro estacionário da malha instável fica sem a interpretação de regime permanente.
- **c.** Adicione um zero com $\arg(s_d+z)=4{,}31^\circ$. Resulta $z=2+0{,}625/\tan(4{,}31^\circ)\approx10{,}2919$. Pelo módulo, $K\approx0{,}0786$. A equação $\Delta=s(s^2+10s+29)-6K(s+z)(s-5)=0$ dá o par requerido e o polo $-5{,}528$. O PI preserva o tipo 1. Para $K>0$, há três polos e dois zeros, o que dá uma única assíntota em 0°. Esse cálculo corrige a lista de ângulos na p. 3.

## Q2 · Identificação e projeto por Bode (pp. 5–9)

- **a.** O patamar inicial e a fase de 0° a $-270^\circ$ identificam o P na FTMA1. A queda inicial de $-20$ dB/década e a fase de $-90^\circ$ a $-360^\circ$ identificam o I na FTMA2.
- **b.** A FTMA1 tem MG de cerca de $63{,}7$ dB e fica abaixo de 0 dB em todo o gráfico (MF indicada como $\infty$). A FTMA2 tem $f_c\approx0{,}0127$ Hz, MF de cerca de $89^\circ$ e MG de cerca de $55{,}8$ dB. Ambos estáveis no caso da prova.
- **c.** A fase-alvo é $-100^\circ$. Para P, $f_c\approx3{,}22$ Hz, $K\approx56{,}2341$. Para I, $f_c\approx0{,}13$ Hz, $K\approx10{,}3514$.
- **d.** Uma solução é levar os zeros a $z=\omega_c$, acrescentando $45^\circ$ em cada passagem. Leia $-145^\circ$ nas curvas originais. Para PD, $f_c\approx10{,}2$ Hz, $z\approx64{,}09$ rad/s, $K\approx2{,}9021$ em $K(s+z)$. Para PI, $f_c\approx0{,}895$ Hz, $z\approx5{,}62$ rad/s, $K\approx13{,}3193$ em $K(s+z)/s$. Ambos aumentaram a passagem mantendo a MF-alvo.

## Texto extraído por página

O texto preserva a ordem das páginas. Confira no PDF as frações, os radicais, os expoentes e os símbolos que apareçam deslocados na extração.

### Página 01

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202026.1%20resolucoes.pdf#page=1)

```text
EL466 · ENGENHARIA DE CONTROLE 2 · UFPE/CTG/DEE

Prova da 3ª Unidade, 2026.1 · Resoluções
Aplicada em 03/07/2026 · 2 questões · 2 resoluções

Resolução da questão 1 5,0 pontos

Planta de fase não-mínima (zero em +5), oscilatória (polos −5 ± 2j ) e com ganho negativo:

                                                                −6(s − 5)            −6(s − 5)
                                              G(s) =                        =
                                                              s2 + 10s + 29   (s + 5 + 2j)(s + 5 − 2j)

Requisitos: (1) ess (degrau) = 0; (2) estável; (3) polos de malha fechada em −2 ± j0,625.

a) Gc (s) = K , K > 0 ou K < 0. A planta é tipo 0 e o controlador também. Logo

                                              30K                                                                     R                R
    Kp = lim Gc (s)G(s) =                         = constante =
                                                              0                         ⇒         ess (degrau) =          =               =
                                                                                                                                           0
                                               29                                                                   1 + Kp             30K

                   s→0
                                                                                                                                    1+

                                                                                                                                        29

Para qualquer K (positivo ou negativo) o erro estacionário é diferente de zero. Viola o requisito (1).

b) Gc (s) = K/s. Equação característica:

                                                                                                 6K(s − 5)
                                     Δ(s) = 1 + Gc (s)G(s)H(s) = 1 −                                               =0
                                                                                         s(s + 5 + 2j)(s + 5 − 2j)

LGR para K > 0:

                                                       6(s − 5)
                                        K⋅                               = +1 (regra de n ⋅ 360°)
                                               s(s + 5 + 2j)(s + 5 − 2j)

    Polos: 0; −5 ± 2j (3 ramos simétricos).
    Zeros: +5; ∞; ∞.

                                               ∑p − ∑z    −10 − 5
                                        σa =            =         = −7,5 ,                               θa = 0°; 180°
                                                np − nz    3−1
```

### Página 02

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202026.1%20resolucoes.pdf#page=2)

![LGR com I e K positivo](figuras/resolucoes-fig-01.webp)

```text
                   LGR de K/s com K > 0 (LGR de 0°)

Como o LGR pode, teoricamente, passar por −2 ± j0,625, o adequado é testar com a regra do ângulo e
verificar se a soma dá 0° (ou n ⋅ 360°). No ponto s0 = −2 + j0,625:

                            ∑ θ = ∠(s0 − 5) − ∠s0 − ∠(s0 + 5 + 2j) − ∠(s0 + 5 − 2j)

                         ∑ θ = 174,90° − 162,65° − 41,19° + 24,62° = −4,3105° =
                                                                               0°

Como a soma não deu 0°, o ponto não pertence ao LGR, logo viola o requisito (3). Atende aos requisitos
(1) e (2): o integrador dá ess = 0 e o sistema é estável para 0 < K < 29/9, pois

                                                                                                          29
    Δ(s) = s3 + 10s2 + (29 − 6K)s + 30K ⇒ Routh: 10(29 − 6K) > 30K ⇒ 0 < K <                                 = 3,2222
                                                                                                          9

(em K = 29/9 os polos cruzam o eixo jω em ±j3,109). Observação: como o ângulo deu pequeno, o LGR
passa próximo do ponto desejado.

LGR para K < 0: K ′ = −K > 0:

                    6(s − 5)                           6(s − 5)
   1 + K′                             = 0 ⇒ K′                           = −1 (regra (2n + 1)180°)
            s(s + 5 + 2j)(s + 5 − 2j)          s(s + 5 + 2j)(s + 5 − 2j)

                                                    θa = 90°; 270°,
                                                                           σa = −7,5
```

### Página 03

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202026.1%20resolucoes.pdf#page=3)

![LGR com I e K negativo](figuras/resolucoes-fig-02.webp)

```text
                   LGR de K/s com K < 0 (K' = −K > 0)

Um ramo vai da origem ao zero em +5 pelo eixo real: está sempre no semiplano direito, portanto é
instável para todo K < 0. Também não cruza −2 ± j0,625 (ver o LGR). Viola os requisitos (2) e (3) e só
atende (1). O LGR com K > 0 é o que atende a 2 dos 3 requisitos, violando o (3).

            K(s + z)
c) Gc (s) =

                     . Para K < 0 ocorrerá o mesmo problema do item anterior: haverá 1 ramo indo da

                s
origem até o zero em +5 (instável para todo K < 0). Logo o LGR promissor é o de K > 0:

                     6K(s + z)(s − 5)                  6(s + z)(s − 5)
  Δ(s) = 1 −                               =0 ⇒ K                           = +1 (regra de n ⋅ 360°)
                 s(s + 5 + 2j)(s + 5 − 2j)        s(s + 5 + 2j)(s + 5 − 2j)

    Polos: 0; −5 ± 2j .
    Zeros: +5; −z ; ∞.

    θa = 0° (e 180°).

Há uma faixa estável no LGR e ess (degrau) = 0. Pode ser que passe em −2 ± j0,625: usa-se a regra do

ângulo para forçar o LGR a passar por este par de polos.

Condição de ângulo em s0 = −2 + j0,625 (o zero em −z soma o ângulo θ5 ):

                                                     θ1 − θ2 − θ3 − θ4 + θ5 = n ⋅ 360°

                                                                       0,625               0,625
                              −4,3105°               + arctan                = 0° ⇒ arctan       = 4,3105°
                                                                       z−2                 z−2

                          soma sem o zero −z

                                          0,625                0,625
                              z−2=                  ⇒ z =2+              = 10,2919
                                       tan(4,3105°)         tan(4,3105°)
```

### Página 04

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202026.1%20resolucoes.pdf#page=4)

![Construção angular do PI](figuras/resolucoes-fig-03.webp)

![LGR com o PI projetado](figuras/resolucoes-fig-04.webp)

```text
                   Regra do ângulo no polo desejado (PI com z = 10,2919)

Condição de módulo em s0 com z = 10,2919:

                ∣s0 ∣ ⋅ ∣s0 + 5 + 2j∣ ⋅ ∣s0 + 5 − 2j∣   s (s2 + 10s + 29)
         K=                                           =                              = 0,0786 + j ⋅ 10−17

                          6 ∣s0 + z∣ ⋅ ∣s0 − 5∣          6(s + z)(s − 5) s=−2+j0,625

A parte imaginária é desprezível (erro numérico): K = +0,0786 .

                                                                0,0786 (s + 10,2919)
                                                  Gc (s) =

                                                                          s
Conferência: com estes valores, Δ(s) = s3 + 9,5284s2 + 26,504s + 24,27 = 0 tem raízes −2 ± j0,625 e
−5,528: estável, com polos desejados e ess = 0. Os três requisitos são atendidos.

                   LGR de K(s+z)/s com z = 10,2919 e K > 0
```

### Página 05

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202026.1%20resolucoes.pdf#page=5)

![Bode inicial das duas FTMAs](figuras/resolucoes-fig-05.webp)

```text
Resolução da questão 2 5,0 pontos

Pelas características, o diagrama de Bode de G(s) parte de 0° e termina em −270° (3 × (−90°)): inicia
sem caimento na magnitude e conclui com −60 dB/década. Isto é, G(s) não tem zeros, tem 3 polos e é
tipo 0.

a) F T M A1 (s) = Gc1 (s) G(s). Note que a FTMA1 inicia em 0° e conclui em −270°, inicia sem caimento e

conclui com −60 dB/década. Logo, por ser similar a G(s), Gc1 (s) é um controlador puramente

proporcional:

                                                             Gc1 (s) = K

F T M A2 (s) = Gc2 (s) G(s) inicia em −90° com −20 dB/década de decaimento, o que é típico de 1 polo na

origem (tipo 1). Além disso, conclui em −360° (4 × (−90°)), o que equivale a 4 polos. Como G(s) é tipo 0
com 3 polos, Gc2 (s) tem 1 polo e ele está na origem. Logo, Gc2 (s) é um integrador puro:

                                                                             K
                                                            Gc2 (s) =

                                                                             s

                   Bode das FTMAs (Figura 2)

b) FTMA1 (associada a Gc1 ): a M F é definida no cruzamento da magnitude em 0 dB. Como a magnitude

está sempre abaixo de 0 dB, M F = ∞ (não tem f0 dB definida).

A M G é definida em −180°: nesta fase, fM G = 26,5 Hz e a magnitude é −63,7 dB. Logo

 M G = +63,7 dB . Como M G > 0 e M F > 0, o sistema é estável.
```

### Página 06

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202026.1%20resolucoes.pdf#page=6)

![Bode da FTMA1 com ganho ajustado](figuras/resolucoes-fig-06.webp)

```text
FTMA2 (associada a Gc2 ): o cruzamento em 0 dB ocorre em f0 dB = 0,0127 Hz . Nesta frequência, a fase

é −91°:

                                                   M F = 180° − 91° = +89°

O cruzamento em −180° ocorre em fM G = 2,39 Hz e a magnitude é −55,8 dB. Logo M G = +55,8 dB .

Como M G > 0 e M F > 0, o sistema é estável.

c) FTMA1 (Gc1 = 1): para alcançar M F = +80°,

                   M F = 180° + ∠F T M A1 (j2πf0 dB ) = 80° ⇒ ∠F T M A1 (j2πf0 dB ) = −100°

Observando o diagrama de Bode, essa fase ocorre em f0 dB = 3,22 Hz . Para que essa frequência seja a

de passagem, a magnitude tem que estar em 0 dB. Porém, a magnitude em 3,22 Hz é −35 dB. Logo, o
ganho tem que ser escalonado de +35 dB:

                                                   Gc1 (s) = 1 ⋅ 1035/20 = 56,2341

                       Item c: FTMA1 com K = 56,2341

FTMA2 (Gc2 = 1/s): para M F = +80°, ∠F T M A2 (j2πf0 dB ) = −100°. Observando o diagrama de Bode,

essa fase ocorre em f0 dB = 0,13 Hz . A magnitude é −20,3 dB, logo deve-se escalonar o ganho em +20,3

dB:

                                                                     1               10,3514
                                              Gc2 (s) =
                                                                       ⋅ 1020,3/20 =

                                                                     s                  s
```

### Página 07

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202026.1%20resolucoes.pdf#page=7)

![Bode da FTMA2 com ganho ajustado](figuras/resolucoes-fig-07.webp)

```text
                        Item c: FTMA2 com K = 10,3514

d) FTMA1: F T M A1,nova = F T M A1 ⋅ K(s + z). Alocando o zero para que ele contribua com +45° na

nova f0 dB (isto é, z = ω0 dB ):

                              M F = 80° = 180° + ∠F T M A1,nova ⇒ ∠F T M A1,nova = −100°

                     ∠F T M A1,nova = ∠F T M A1 + 45° = −100° ⇒ ∠F T M A1 (j2πf0 dB ) = −145°

Localizando a frequência dessa fase no diagrama: f0 dB = 10,2 Hz . O zero é numericamente igual a ω0 dB :

                                                                         z = 2π ⋅ 10,2 = 64,09 rad/s

Para que essa frequência seja a de passagem, a magnitude é 0 dB. Faz-se o ajuste do ganho para casar
com o 0 dB (∣F T M A1 (j2πf0 dB )∣ = 10−48,4/20 , ou seja, −48,4 dB):

                   ∣F T M A1,nova ∣ = ∣F T M A1 ∣ ⋅ K ⋅ ∣j2πf0 dB + 2πf0 dB ∣ = 10−48,4/20 ⋅ K ⋅

                                                                                                                                        2 ⋅ 2π ⋅ 10,2

                       1 (0 dB)

                                                                                  1
                                                          K=                                                ⇒ K = 2,9021
                                                               10−48,4/20 ⋅

                                                                                      2 ⋅ 2π ⋅ 10,2

                                                                     Gc1 (s) = 2,9021 (s + 2π ⋅ 10,2)
```

### Página 08

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202026.1%20resolucoes.pdf#page=8)

![Bode da FTMA1 com zero e ganho ajustados](figuras/resolucoes-fig-08.webp)

```text
                   Item d: FTMA1 com zero em 2π·10,2

FTMA2: F T M A2,nova = F T M A2 ⋅ K(s + z), com ∠F T M A2,nova = ∠F T M A2 + ∠(s + z). Para

M F = 80°, ∠F T M A2,nova = −100° e então ∠F T M A2 (j2πf0 dB ) = −145°. A fase −145° em FTMA2

ocorre em f0 dB = 0,895 Hz . Como o zero é igual a ω0 dB :

                                                   z = 2π ⋅ 0,895 = 5,62 rad/s

O ajuste de ganho é feito para dar 0 dB em f0 dB , com ∣F T M A2 ∣ = −40,5 dB:

                                                                                                         13,3193 (s + 2π ⋅ 0,895)
        1 = K ⋅ 10−40,5/20 ⋅          2 ⋅ 2π ⋅ 0,895 ⇒ K = 13,3193 ,
                                                                                             Gc2 (s) =

                                                                                                                    s
```

### Página 09

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202026.1%20resolucoes.pdf#page=9)

![Bode da FTMA2 com zero e ganho ajustados](figuras/resolucoes-fig-09.webp)

```text
                   Item d: FTMA2 com zero em 2π·0,895

Comparação com a letra (c):

    FTMA1: f0 dB foi de 3,22 Hz para 10,2 Hz.

    FTMA2: f0 dB foi de 0,13 Hz para 0,895 Hz.

Nos dois casos a frequência de passagem aumentou, ou seja, os transitórios aceleraram.
```
