# EL466 · 3ª unidade · 2024.2 · Resoluções

[PDF original (6 páginas)](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202024.2%20resolucoes.pdf) · [Questões do semestre](questoes.md) · [Índice de provas](../README.md)

## Q1 · PI por refinamento (pp. 1–4)

- **a.** $s_d=-5{,}88/T_s=-2{,}4$. Use $K=-s(s+5)(s+10)(s+15)/[100(s+z)]$ e $dK/ds=0$ no alvo, obtendo $z\approx7{,}9899$ e $K\approx1{,}0690$.
- **b.** O par calculado com o ajuste de $T_s$ usado no gabarito é $-2{,}4601\pm j2{,}5807$. O zero acrescenta cerca de $29{,}61^\circ$ no polo superior. Use fase e módulo para $z\approx7{,}0012$, $K\approx2{,}5218$.
- **c.** Em ambos os LGRs há quatro polos, um zero finito e três assíntotas com ângulos de 60°, 180° e 300°. O par polo-zero à esquerda está cerca de 3–4 vezes mais longe do eixo imaginário que os polos escolhidos, abaixo da regra prática de 5 vezes usada na resolução. As simulações dão aproximadamente $2{,}47$ s em (a) e $1{,}72$ s em (b).

## Q2 · Leitura do Bode (pp. 4–6)

| Curva | Controlador | MF | MG | Passagem aproximada do gabarito |
| --- | --- | ---: | ---: | ---: |
| y | P | 65° | 25 dB | 2 Hz |
| x | I | 65° | 27 dB | 0,17 Hz |
| z | PI | 65° | 37 dB | 0,55 Hz |

O P parte com patamar e fase 0°. I e PI partem com fase $-90^\circ$ e inclinação $-20$ dB/década. O I tende a $-360^\circ$, e o zero do PI leva sua fase final a $-270^\circ$. Os três projetos são estáveis no exemplo. A leitura refinada da p. 5 dá passagens de aproximadamente 1,85 Hz, 0,13 Hz e 0,53 Hz, respectivamente. P é o mais rápido dos três. PI é o mais rápido entre os que zeram o erro ao degrau.

## Texto extraído por página

O texto preserva a ordem das páginas. Confira no PDF as frações, os radicais, os expoentes e os símbolos que apareçam deslocados na extração.

### Página 01

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202024.2%20resolucoes.pdf#page=1)

```text
EL466 · ENGENHARIA DE CONTROLE 2 · UFPE/CTG/DEE

Prova da 3ª Unidade, 2024.2 · Resoluções
Aplicada em 09/04/2025 · 2 questões · 2 resoluções

Resolução da questão 1 5,0 pontos
                                                                                                                                  100K(s + z)
                                    F T M A(s) = Gc (s)G(s) =                                                                                        = −1
                                                                                                                            s(s + 5)(s + 10)(s + 15)

Como o PI tem um polo na origem, ess (degrau) = 0 e descarta-se z = 0.

a) Um par de polos criticamente amortecidos com Ts (2%) = 2,45 s: ζ = 1. Achar ωn :

                                                           9,274 ⋅ 1 − 3,394        9,274 − 3,394
                                    Ts (2%) =                                ⇒ ωn =               = 2,4
                                                                                        2,45

                                                                   ωn

Com ζ = 1 e ωn = 2,4, os polos são p1,2 = −ζωn = −2,4 : polos reais e iguais saindo para o plano complexo (ponto de saída

do eixo real).

Regra de refinamento 1: pontos de saída e entrada.

                                              s(s + 5)(s + 10)(s + 15)    s4 + 30s3 + 275s2 + 750s
                                  K=−                                  =−
                                                     100(s + z)                  100(s + z)

                          dK
                             = 0 ⇒ (4s3 + 90s2 + 550s + 750)(s + z) − (s4 + 30s3 + 275s2 + 750s) = 0

                          ds
                                                                                                                                                          3s4 + 60s3 + 275s2
                     3s4 + 60s3 + 275s2 + (4s3 + 90s2 + 550s + 750) z = 0 ⇒ z =
                                                                                                                                                      −(4s3 + 90s2 + 550s + 750)

Substituindo s = −2,4 na equação, obtém-se:

                                                            z = 7,9899
                                                                                                                   (zero em − 7,9899)

Substituindo z = 7,9899 e s = −2,4 em K :

                                                                                                                                         1,0690 (s + 7,9899)
                                              K = 1,0690 ,                                                Gc (s) =

                                                                                                                                                  s

b) Um par de polos complexos conjugados com Mp % = 5% e Ts = 1,5105 s: ζ = 0,69.

                                                          3,716           3,716
                                          Ts =                  ⇒ ωn =               = 3,5654 rad/s
                                                                       0,69 ⋅ 1,5105

                                                           ζωn

                                          p1,2 = −ζωn ± jωn
                                                                                                                  1 − ζ 2 = −2,4601 ± j2,5807

Regra de refinamento 4 (condição de ângulo). Polos de MA: 0; −5; −10; −15. Zero de MA: −z .
```

### Página 02

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202024.2%20resolucoes.pdf#page=2)

![Construção angular no polo desejado](figuras/resolucoes-fig-01.webp)

```text
                         Regra do ângulo no polo desejado (item b)

                                                              −θ1 − θ2 + θ3 − θ4 − θ5 = (2n + 1)180°

Com θ1 do polo em 0, θ2 do polo em −5, θ3 do zero em −z , θ4 do polo em −10 e θ5 do polo em −15:

            2,5807               2,5807                2,5807                 2,5807                 2,5807
−tg−1 (             ) − tg−1 (            ) + tg−1 (            ) − tg−1 (             ) − tg−1 (             ) = (2n + 1)180°
            −2,4601            5 − 2,4601            z − 2,4601            10 − 2,4601            15 − 2,4601

O ângulo do polo na origem está no 2º quadrante (180° − arctg). Numericamente:

                                                                       2,5807
                   −133,6295° − 45,4565° + tg−1 (                               ) − 18,8947° − 11,6291° = (2n + 1)180° (n = −1)
                                                                     z − 2,4601

                                                                2,5807
                                               tg−1 (                    ) = 209,6097° − 180° = 29,6097°
                                                              z − 2,4601

                                                                 2,5807
                                       z = 2,4601 +                        ⇒ z = 7,0012                                   (zero em − 7,0012)
                                                              tg(29,6097°)

Substituindo z = 7,0012 e s = −2,4601 + j2,5807 em K :

                                                                                                                                                   2,5218 (s + 7,0012)
                         K = 2,5218
                                           (a parte imaginaˊria eˊ da ordem de 10−15 ),                                      Gc (s) =

                                                                                                                                                            s

c) Com K como incógnita, os dois LGRs têm a mesma estrutura:

                                      100(s + z)
                           K                            = −1,                                     z1 = 7,9899 (item a),                      z2 = 7,0012 (item b)
                               s(s + 5)(s + 10)(s + 15)

    Polos: 0; −5; −10; −15. Zeros: −z ; ∞; ∞; ∞ (4 ramos simétricos).

                                          = −10 + ⇒ {
                   (−30) − (−z)   −30 + z        z    −7,3367 (z1 )                                                                          (2n + 1)180°
            σa =                =                                   ,                                                       θa =                          = 60°; 180°; 300°

                      4−1           3            3    −7,6663 (z2 )                                                                               3
```

### Página 03

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202024.2%20resolucoes.pdf#page=3)

![LGR do primeiro PI](figuras/resolucoes-fig-02.webp)

![LGR do segundo PI](figuras/resolucoes-fig-03.webp)

```text
                   LGR com o PI do item a (z = 7,9899)

                   LGR com o PI do item b (z = 7,0012)

Nota-se, nos dois possíveis LGRs, que os polos mais à direita são −2,4 (duplo) ou −2,4601 ± j2,5807. Mais à esquerda há um
zero em −7,9899 ou −7,0012. Próximo dele há um polo, entre −10 e −7,9899 ou entre −10 e −7,0012. Esse par polo-zero
ainda pesa na resposta frente aos polos usados nos projetos (−2,4 ou −2,4601 ± j2,5807), pois está a apenas entre 3× e 4×
a distância, e não 5× ou mais. Logo, a hipótese de dominância não se cumpre.

   Nota do monitor: simulando os dois projetos, o tempo de acomodação (2%) real é ≈ 2,47 s no item (a) (previsto: 2,45 s) e
   ≈ 1,72 s no item (b) (previsto: 1,51 s, com sobressinal de cerca de 5,2%). A diferença maior no item (b) é o efeito do par
   polo-zero que não é desprezível.
```

### Página 04

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202024.2%20resolucoes.pdf#page=4)

![Degraus dos dois projetos por LGR](figuras/resolucoes-fig-04.webp)

![Bode original das três FTMAs](figuras/resolucoes-fig-05.webp)

```text
                    Respostas ao degrau dos dois projetos

Resolução da questão 2 5,0 pontos

Pelo enunciado: G(s) tem 3 polos, nenhum zero e é tipo 0; H(s) = 1; os controladores são P, I e PI.

                    As três FTMAs (Figura 2)

a) Controlador P:

                                                                            K
                                        F T M A1 (s) = Kp                                   = −1
                                                                (s + p1 )(s + p2 )(s + p3 )

Por não ter polos na origem, a fase parte de 0°. Por ter 3 polos, a fase termina (em altas frequências) em −270° (3 × −90°).
Note que a FTMAy é a única que cumpre estes requisitos.

A frequência de passagem é f0 dB ≈ 2 Hz, onde a fase é −115°:
```

### Página 05

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202024.2%20resolucoes.pdf#page=5)

```text
                                  M F = 180° + ∠F T M A1 (jω) 0 dB = 180° − 115° = +65°

Em ∠F T M A1 (jω) = −180°, ∣F T M A1 (jω)∣dB = −25 dB:

                                               M G = 0 dB − ∣F T M A1 (jω)∣dB = +25 dB

Sistema estável, pois M F > 0° e M G > 0 dB. f0 dB ≈ 2 Hz .

b) Controlador I:

                                                                             Ki K
                                           F T M A2 (s) =                                      = −1

                                                                  s(s + p1 )(s + p2 )(s + p3 )

O polo na origem faz a fase iniciar em −90°. A influência dos 4 polos em alta frequência faz a fase ir para −360°, pois é igual a
4 × −90°. Além disso, o gráfico de magnitude inicia com queda de 20 dB/década. Note que a FTMAx é a única que cumpre
estes requisitos.

A frequência de passagem é f0 dB ≈ 0,17 Hz, onde a fase é −115°:

                                               M F = 180° + ∠F T M A2 (jω) 0 dB = +65°

Em ∠F T M A2 (jω) = −180°, ∣F T M A2 (jω)∣dB = −27 dB:

                                                  M G = 0 dB − (−27 dB) = +27 dB

Sistema estável, pois M F > 0° e M G > 0 dB. f0 dB ≈ 0,17 Hz .

c) Controlador PI:

                                                                        Kp (s + z) K
                                           F T M A3 (s) =                                      = −1

                                                                  s(s + p1 )(s + p2 )(s + p3 )

Por ter polo na origem, a fase inicia em −90°. Ao longo da frequência surgem 3 polos e 1 zero, com saldo de 3 − 1 = 2, ou
seja, 2 × −90° = −180°. Logo, a fase conclui em −270° (−90° − 180°). Na magnitude, ocorre o decaimento de 20 dB/década
vindo do polo na origem. Devido ao zero, ocorre uma ligeira subida na fase no meio do gráfico. Note que a FTMAz é a única
que cumpre estes requisitos.

A frequência de passagem é f0 dB ≈ 0,55 Hz, onde a fase é −115°:

                                               M F = 180° + ∠F T M A3 (jω) 0 dB = +65°

Em ∠F T M A3 (jω) = −180°, ∣F T M A3 (jω)∣ = −37 dB:

                                                  M G = 0 dB − (−37 dB) = +37 dB

Sistema estável, pois M F > 0° e M G > 0 dB. f0 dB ≈ 0,55 Hz .

   Nota do monitor: pelos dados do gráfico, as frequências de passagem exatas são cerca de 1,85 Hz (P), 0,13 Hz (I) e 0,53
   Hz (PI); o gabarito as arredonda para 2, 0,17 e 0,55 Hz. A ordem entre elas, que é o que as letras (d) e (e) usam, não
   muda.

d) Para ter o menor Ts (2%) possível, basta ter a maior frequência de passagem possível:

                             P → f0 dB ≈ 2 Hz,
                                                            I → f0 dB ≈ 0,17 Hz,
                                                                                                                                  PI → f0 dB ≈ 0,55 Hz
```

### Página 06

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202024.2%20resolucoes.pdf#page=6)

![Degraus com P, I e PI](figuras/resolucoes-fig-06.webp)

```text
O P é o sistema de controle com menor Ts (2%).

e) Para ter ess (degrau) = 0, o sistema deve ter na F T M A(s), pelo menos, 1 polo na origem. Somente os sistemas com

controladores I e PI atendem o critério. Para ter o menor Ts (2%), basta escolher o sistema com maior frequência de passagem

entre os viáveis:

                                         I → f0 dB ≈ 0,17 Hz,

                                                                    PI → f0 dB ≈ 0,55 Hz

O PI é o sistema com menor Ts (2%) entre os de ess (degrau) nulo.

                    Respostas ao degrau em malha fechada: P × I × PI
```
