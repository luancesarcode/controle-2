# EL466 · 3ª unidade · 2021.2 · Resoluções

[PDF original (7 páginas)](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202021.2%20resolucoes.pdf) · [Questões do semestre](questoes.md) · [Índice de provas](../README.md)

## Q1 · LGR e PI (pp. 1–5)

- **a–b.** Para $\sigma=-6$, imponha $K=-\sigma(\sigma+10)(\sigma+30)/[100(\sigma+z)]$ e $dK/d\sigma=0$. Resulta $z=14$ e $K=0{,}72$. A faixa é $-30<-z<-10$. Com $z=14$, o polinômio normalizado de $dK/d\sigma=0$ é $\sigma^3+41\sigma^2+560\sigma+2100$, conforme a correção do monitor na p. 3.
- **c.** $T(s)=72(s+14)/[(s+6)^2(s+28)]$. O modelo reduzido $36/(s+6)^2$ dá $T_s\approx0{,}98$ s. O original dá $0{,}924$ s. O zero em $-14$ está mais próximo dos polos dominantes que o polo em $-28$ e afeta o transitório.
- **d.** No modelo nominal, coloque o zero em $-10$. A redução resulta em denominador $s^2+30s+100K$. Para um polo duplo em $-15$, $K=2{,}25$ e $T_s\approx0{,}392$ s.

## Q2 · Projeto no Bode (pp. 5–7)

- **a–b.** A leitura inicial dá $f_c\approx9$ Hz, MF de cerca de $-45^\circ$ e MG de cerca de $-25$ dB. A fase-alvo $-120^\circ$ ocorre em $f_1\approx0{,}4$ Hz com magnitude $+50$ dB. Multiplique o ganho original por $10^{-50/20}\approx0{,}0032$.
- **c–e.** Em 4 Hz a fase de cerca de $-195^\circ$ daria MF de $-15^\circ$ só com ganho. Use $z=0{,}8\pi$ rad/s no fator $(s+z)/(10z)$. Em 4 Hz esse fator acrescenta $\arctan(10)\approx84{,}29^\circ$ e $20\log_{10}(\sqrt{101}/10)\approx0{,}043$ dB. Com a leitura refinada da p. 7, use cerca de $0{,}14K$ e MF de $69^\circ$. A leitura arredondada do gabarito usa $0{,}1K$ e MF de $75^\circ$.
- **f.** A inclinação inicial de $-20$ dB/década e a fase inicial de cerca de $-90^\circ$ indicam um integrador no laço. Para a configuração de rastreamento assumida na resolução e malha estável, $e_{ss}=0$ ao degrau. Com sensor não unitário, diferencie erro no somador de erro físico de posição.

## Texto extraído por página

O texto preserva a ordem das páginas. Confira no PDF as frações, os radicais, os expoentes e os símbolos que apareçam deslocados na extração.

### Página 01

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202021.2%20resolucoes.pdf#page=1)

![LGR para z = 5](figuras/resolucoes-fig-01.webp)

```text
EL466 · ENGENHARIA DE CONTROLE 2 · UFPE/CTG/DEE

Prova da 3ª Unidade, 2021.2 · Resoluções
Aplicada em 16/05/2022 · 2 questões · 2 resoluções

Resolução da questão 1 5,0 pontos

a)

                                                            Kpi (s + z)         100
                              Kpi Gc (s)G(s)H(s) =                      ⋅                  = −1

                                                                          (s + 10)(s + 30)

                                                                 s

     Polos: 0; −10; −30

     Zeros: −z ; ∞; ∞ (3 ramos simétricos e 2 assíntotas)

                      ∑p − ∑z    −40 − (−z)        z                                    (2n + 1)180°
               σa =            =            = −20 + ,                            θa =                = 90°; 270°
                       np − nz     3−1             2                                        3−1

Os segmentos do eixo real dependem da posição do zero. Um esboço por intervalo:

                     LGR i: zero entre 0 e −10 (z = 5)
```

### Página 02

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202021.2%20resolucoes.pdf#page=2)

![LGR para z = 25](figuras/resolucoes-fig-02.webp)

![LGR para z = 40](figuras/resolucoes-fig-03.webp)

```text
                   LGR ii: zero entre −10 e −30 (z = 25)

                   LGR iii: zero à esquerda de −30 (z = 40)

Como σa = −20 + z/2, cada intervalo de z leva as assíntotas a uma faixa diferente do eixo real:

    LGR i (0 < z < 10): as assíntotas ficam entre −20 e −15. Não é viável ter polos reais e iguais em −6.
    LGR iii (z > 30): as assíntotas ficam entre −5 e +∞. Existe uma chance remota de o ponto de saída
    estar em −6, mas é pouco provável.

    LGR ii (10 < z < 30): as assíntotas ficam entre −15 e −5. É a opção de maior probabilidade de ter o
    par de polos em −6. O ponto médio entre os polos em 0 e −10 seria −5, porém, com um zero entre
    −10 e −30, o ponto de saída é atraído pelo zero e fica entre −10 e −5.

                                        LGR ii: o zero em − z entre − 10 e − 30

b) Fazendo s = σ na equação característica:
```

### Página 03

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202021.2%20resolucoes.pdf#page=3)

![LGR para z = 14](figuras/resolucoes-fig-04.webp)

```text
                            100(σ + z)                    σ(σ + 10)(σ + 30)    σ 3 + 40σ 2 + 300σ
               Kpi                         = −1 ⇒ Kpi = −                   =−
                         σ(σ + 10)(σ + 30)                   100(σ + z)            100(σ + z)

                                                                                      dKpi
Os pontos de saída (e de entrada) do eixo real são as raízes de                            = 0:

                                                                                       dσ
                               dKpi    (3σ 2 + 80σ + 300)(σ + z) − (σ 3 + 40σ 2 + 300σ)
                                    =−                                                  =0

                                                         100(σ + z)2

                                dσ
                                                     2σ 3 + (40 + 3z)σ 2 + 80z σ + 300z = 0

Para σ = −6 ser um ponto de saída, esta equação tem de se anular em σ = −6:

       2(−6)3 + (40 + 3z)(−6)2 + 80z(−6) + 300z = 0 ⇒ −432 + 1440 + 108z − 480z + 300z = 0

                                                         1008 − 72z = 0 ⇒ z = 14

Este valor está no intervalo 10 < z < 30, ou seja, corresponde ao LGR ii. Conferindo todos os pontos com
z = 14:

                             2σ 3 + 82σ 2 + 1120σ + 4200 = 0 ⇒ σ 3 + 41σ 2 + 560σ + 2100 = 0
               σ1 = −6 (ponto de saıˊda),
                                                            σ2,3 = −17,5 ± j6,6 (sem sentido fıˊsico, não são reais)

   Nota do monitor: no manuscrito o termo independente do cubo aparece como 2400, mas com z = 14
   ele vale 300z/2 = 2100, que é o valor que anula o polinômio em σ = −6 e dá as raízes complexas
   −17,5 ± j6,6 citadas no gabarito.

O ganho no ponto σ = −6, com z = 14:

                                               (−6)3 + 40(−6)2 + 300(−6)   576
                                Kpi = −                                  =     ⇒ Kpi = 0,72
                                                     100(−6 + 14)          800

                          LGR com o PI projetado (z = 14)

                                                            (           )
```

### Página 04

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202021.2%20resolucoes.pdf#page=4)

![Comparação dos degraus dos projetos da Q1](figuras/resolucoes-fig-05.webp)

```text
                                                       0,72(s + 14)
c) O controlador projetado é Gc (s) =
                                                                    . Com a planta, a função de transferência de malha

                                                            s
fechada é:

                                                                                        72(s + 14)
                                                      T (s) =
                                                                   s3 + 40s2 + 372s + 1008

Polos de MF: p1 = p2 = −6, p3 = −28. Zero de MF: −14.

Desprezando o polo em −28 e o zero em −14 (o ganho estático é mantido em 1):

                                        72 (s + 14)         36
                        T (s) ≈              2
                                                      ≈ 2           ⇒ ζ = 1, ωn = 6 rad/s
                                     (s + 6) (s + 28)  s + 12s + 36

                                                      9,274ζ − 3,394   9,274 − 3,394
                                    Ts (2%) =                        =               = 980 ms
                                                                             6

                                                            ωn

                   Resposta ao degrau: real × aproximada × projeto do item d

Foram desprezados um zero em −14 e um polo em −28. Como o zero está mais próximo do eixo jω que
o polo desprezado, espera-se que o sistema real tenha um tempo de acomodação melhor que o do
sistema aproximado (924 ms contra 980 ms). Porém, a diferença é pequena, porque o polo em −28 e o
zero em −14 estão entre 2× e 5× da distância do par de polos principais em −6: não são desprezíveis de
verdade, mas também não pesam muito.

d) Sim. Basta posicionar o zero para cancelar o polo mais lento da planta, sem cancelar o polo da
origem. Logo:

                                                                                z = 10

                                                       100Kpi (s + 10)     100Kpi          ωn2
                              Gc (s)G(s) =                              =           =

                                                      s(s + 10)(s + 30)   s(s + 30)   s(s + 2ζωn )

Forçando ζ = 1 (criticamente amortecido):

                              2ζωn = 30 ⇒ ωn = 15 ⇒ 100Kpi = 152 ⇒ Kpi = 2,25
```

### Página 05

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202021.2%20resolucoes.pdf#page=5)

![Bode original](figuras/resolucoes-fig-06.webp)

```text
                                       9,274 − 3,394                                            2,25(s + 10)
                         Ts (2%) =                   = 392 ms ,                  Gc (s) =
                                             15

                                                                                                     s

Resolução da questão 2 6,0 pontos

Dados do diagrama da Figura 2, com Gc (s) = K (a FTMA é KG(s)H(s)): em f ≈ 0,4 Hz o ganho é cerca

de +50 dB e a fase cerca de −120°; em ≈ 2,3 Hz a fase é −180° e o ganho cerca de +25 dB; em ≈ 4 Hz
o ganho é cerca de +20 dB e a fase −195°; e em ≈ 9 Hz o ganho é 0 dB e a fase cerca de −225°.

a) Na frequência de passagem (0 dB), cerca de 9 Hz, a fase é cerca de −225°, dando uma margem de fase
de:

                                        M F = 180° + ϕ = 180° − 225° = −45°

Como a margem de fase é negativa, o sistema é instável.

Em ≈ 2,3 Hz a fase é −180° e o ganho é cerca de +25 dB. A margem de ganho é:

                                             M G = 0 dB − ganho = −25 dB

Como a margem de ganho também é negativa, ela só confirma a instabilidade.

                   Bode da FTMA original (Figura 2)

b) Para M F = +60° = 180° + ϕ, a fase precisa ser ϕ = −120° . Esta fase é alcançada em 0,4 Hz. Para

forçar o ganho a 0 dB nesta frequência, é necessário transladar o gráfico de ganho de −50 dB (o gráfico
original tem cerca de +50 dB em 0,4 Hz). Assim:

                                      20 log10 A = −50 ⇒ A = 10−50/20 ≈ 0,0032
```

### Página 06

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202021.2%20resolucoes.pdf#page=6)

![Bode com MF de 60°](figuras/resolucoes-fig-07.webp)

```text
                                        Gc (s) = K ⋅ 0,0032 ,
                                                                              f0 dB = 0,4 Hz

                   Item b: ganho ajustado para MF = 60°

c) Com f1 = 0,4 Hz, a frequência desejada é 10f1 = 4 Hz. Nesta frequência a fase é cerca de −195°, o

que dá uma margem de fase de:

                                         M F = 180° + ϕ = 180° − 195° = −15°

Alterar K só sobe ou desce a curva de magnitude, sem mexer na curva de fase. Logo, não há como
garantir estabilidade em 4 Hz para nenhum valor de K .

d) O zero deve ser colocado uma década abaixo da frequência de interesse 10f1 = 4 Hz, ou seja, em f1 .

Em rad/s:

                                                z = 2πf1 = 2π ⋅ 0,4 = 0,8π rad/s

Com este z , garante-se em 10f1 : ganho igual (o termo 10z compensa ∣jω + z∣) e fase aumentada em cerca
de +90°.

                                                        K(s + 0,8π)
e) Com z = 0,8π , o controlador fica Gc (s) =                       . Como dito, em 10f1 = 4 Hz garantem-se:
                                                            8π

    ganho inalterado (igual ao gráfico original) em 4 Hz;

    fase aumentada em +90° em 4 Hz.

No gráfico original, o ganho em 4 Hz é aproximadamente +20 dB e a fase é −195°. Logo, após inserir o
zero em 0,8π :

    ganho = +20 dB (inalterado);
```

### Página 07

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202021.2%20resolucoes.pdf#page=7)

![Bode após ação derivativa](figuras/resolucoes-fig-08.webp)

```text
    fase = −195° + 90° = −105°.

Para a frequência de passagem ser 4 Hz, é necessário reduzir o ganho de −20 dB (translação), o que
equivale a multiplicar K por 10−20/20 = 0,1:

                                                                    0,1K (s + 0,8π)
                                                       Gc (s) =
                                                                          8π

A margem de fase neste caso é:

                                        M F = 180° + ϕ = 180° − 105° = +75°

Desta forma, garante-se um sistema estável.

   Nota do monitor: lendo o gráfico com mais cuidado, o ganho em 4 Hz é cerca de +17 dB (e não +20
   dB), e o zero em 0,8π soma cerca de 84° de fase (e não 90°). Com leituras mais finas, o ganho a
   aplicar seria cerca de 0,14K e a margem de fase cerca de 69°. A conclusão é a mesma: sistema
   estável e com boa margem. O gráfico abaixo usa o fator 0,144.

                   Itens d e e: zero em 0,8π rad/s e ganho reduzido

f) A fase do diagrama de Bode inicia em −90° na frequência 0,01 Hz. Além disso, o ganho cai de +80 dB
para +60 dB de 0,01 Hz para 0,1 Hz, ou seja, −20 dB em uma década. Um sistema com decaimento de
−20 dB/dec e fase de −90° nas baixíssimas frequências corresponde a 1 polo na origem da FTMA, ou
seja, tipo 1. Logo:

                                         R
                    ess (degrau) =            ,         Kp = lim Gc (s)G(s) = ∞ ⇒ ess (degrau) = 0
                                       1 + Kp

                                                                  s→0
```
