# EL466 · 3ª unidade · 2023.1 · Resoluções

[PDF original (7 páginas)](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202023.1%20resolucoes.pdf) · [Questões do semestre](questoes.md) · [Índice de provas](../README.md)

## Q1 · Cascata (p. 1)

A ordem mínima esperada é 2, com variáveis de estado distintas nas duas malhas. Segundo o critério da disciplina, o arranjo é opcional se as energias nominais são da mesma ordem de grandeza e necessário para proteger a variável interna quando a energia nela armazenada é muito menor e um transitório da malha simples pode levar a esforço excessivo. A passagem de cada malha interna deve ser pelo menos dez vezes a da adjacente externa. Assim, o projeto externo pode aproximar a interna fechada por seu ganho em baixa frequência.

## Q2 · Anti-windup (pp. 1–2)

O comparador verifica se o comando coincide com o valor limitado. Quando satura, sua saída vira 0 e o integrador mantém o estado. O termo proporcional continua respondendo ao erro, somado ao termo integral congelado. Sem saturação, o comparador volta a 1 e a integração é retomada. Essa estratégia de clamping reduz sobressinal e acomodação extra devidos ao acúmulo no integrador.

## Q3 · P, I e PI (pp. 2–7)

- **a.** Planta tipo 0 com três polos. Pelo patamar de $-20$ dB, $G(0)\approx0{,}1$ e $e_{ss}\approx0{,}909$ ao degrau unitário com ganho inicial.
- **b.** Em $\angle G=-120^\circ$, leia $f_c=54$ Hz e $-38{,}4$ dB. Então $K_p\approx83{,}17$.
- **c.** O integrador acrescenta $-90^\circ$. Leia $\angle G=-30^\circ$ em $4$ Hz e $-21$ dB. Resulta $K_i\approx281{,}99$.
- **d.** Uma escolha é $f_c=24$ Hz, com $\angle G=-90^\circ$ e $-30{,}4$ dB. O zero deve adicionar $60^\circ$ para compensar parte do atraso de fase de $1/s$. Assim $z=2\pi\cdot24/\tan(60^\circ)\approx87{,}06$ rad/s e $K_p\approx28{,}68$. I e PI zeram o erro ao degrau para a malha estável. O PI tem passagem intermediária.

## Texto extraído por página

O texto preserva a ordem das páginas. Confira no PDF as frações, os radicais, os expoentes e os símbolos que apareçam deslocados na extração.

### Página 01

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202023.1%20resolucoes.pdf#page=1)

```text
EL466 · ENGENHARIA DE CONTROLE 2 · UFPE/CTG/DEE

Prova da 3ª Unidade, 2023.1 · Resoluções
Aplicada em 27/09/2023 · 3 questões · 3 resoluções

Resolução da questão 1 2,0 pontos

a) A ordem mínima é a 2ª ordem: o sistema precisa ter pelo menos 2 elementos armazenadores de
energia. Um elemento, intermediário, é o responsável pela malha interna, e o outro elemento, ligado à
variável de saída, é o responsável pela malha externa.

b) O controle em cascata é opcional quando os elementos armazenadores de energia das malhas interna
e externa possuem, no ponto de equilíbrio (nominal) do sistema, energias armazenadas próximas (mesma
ordem de grandeza).

O controle em cascata se torna obrigatório quando os elementos armazenadores internos possuem, no
ponto de equilíbrio, energia muito inferior à do elemento armazenador da malha externa (diferença de
ordem de grandeza). Neste caso, o controle em cascata permite atingir bom desempenho sem danificar os
elementos físicos da planta.

c) Para um controle com N malhas, sendo 1 externa e N − 1 internas, a regra é: a frequência de
passagem de uma malha deve ser 10 vezes maior que a da malha imediatamente externa e 10 vezes
menor que a da malha imediatamente interna. Em outras palavras:

                                               f0int 1
                                                         f0int 2
                                                                   f0int 3
                                                                                 f0int N −1

                                        dB <
                                     f0ext                                   ⋯ <
                                                  dB        dB        dB            dB
                                                       <         <         <

                                                10       100       1000          10N −1

Assim, cada malha interna é pelo menos uma década mais rápida que a malha que a envolve, e a malha
externa enxerga a interna como um ganho praticamente instantâneo.

Resolução da questão 2 2,0 pontos

a) Esta estratégia recebe o nome de anti-windup. Ela recebe este nome porque evita o efeito windup nos
integradores do controlador do sistema de controle, ou seja, evita que energia demasiada seja acumulada
durante a operação saturada da planta.

b) Esta estratégia deve ser aplicada sempre que:

 1. o controlador tenha integradores em sua estrutura;

 2. o transitório do sistema de controle faça a planta entrar em saturação com frequência, ou seja, em
    sistemas de controle de rápido transitório.

O benefício da estratégia anti-windup é evitar que o integrador acumule energia quando a planta estiver
saturada (durante transitórios de mudança de referência ou perturbação). Este acúmulo indevido, que
ocorre sem a estratégia, provoca aumento do tempo de acomodação e aumento de sobressinal em
```

### Página 02

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202023.1%20resolucoes.pdf#page=2)

```text
comparação com o projeto original, o que pode não atender aos requisitos de projeto. Com a estratégia
ativa, o tempo de acomodação e o sobressinal tendem a voltar para valores próximos aos do projeto
original.

c) A lógica é a seguinte:

 1. Quando a planta satura, a entrada e a saída do bloco saturador se tornam distintas. Com isso, a saída
        do comparador (==) se torna zero. Ao multiplicar zero com o sinal de erro, a entrada do integrador se
        torna zero. Assim, o integrador fica desabilitado: nem carrega, nem descarrega, e fica fixo no último
        valor antes da saturação. Neste instante, o controle se torna proporcional puro (P).

 2. Quando a saída se aproxima da referência, o erro se torna pequeno e a saída do controlador deixa de
        saturar. Neste instante, o comparador (==) se torna 1 e o erro volta a entrar no integrador, ou seja, ele
        é habilitado. Assim, volta-se a operar com o controlador PI, obtendo erro nulo para entradas em
        degrau.

Resolução da questão 3 6,0 pontos

a) A fase do diagrama se inicia em 0° e termina em −270°. Por não ter zeros, a FTMA tem 3 polos fora da
origem: G(s) é tipo 0. Logo, o erro estacionário para entradas do tipo degrau é não-nulo:

                                                          R
                                             ess =             ,          Kp = lim G(s)
                                                        1 + Kp

                                                                                s→0

Kp é o ponto do gráfico de magnitude com f → 0, que vale −20 dB, ou seja, Kp ≈ 0,1:

                                                          R
                                           ess =               ≈ 0,91R ⇒ não-nulo
                                                       1 + 0,1
```

### Página 03

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202023.1%20resolucoes.pdf#page=3)

![Bode original](figuras/resolucoes-fig-01.webp)

```text
                                   FTMA original (Figura 2)

b) Com Gc1 = 1 e H = 1, tem-se F T M A1 (s) = Gc1 (s)G(s)H(s) = G(s). Com o controlador proporcional,

F T M A2 (s) = Gc2 (s)G(s)H(s) = Kp F T M A1 (s).

Para atingir M F = +60°, é necessário que, na frequência de passagem por 0 dB:

                               M F = 180° + ∠F T M A2 (jωpass2 ) = 60° ⇒ ∠F T M A2 (jωpass2 ) = −120°

Como F T M A2 = Kp F T M A1 e Kp > 0, o gráfico de fase de F T M A2 é igual ao de F T M A1 . Assim,

∠F T M A2 (jωpass2 ) = −120° ocorre no ponto de 54 Hz:

                                                                        fpass2 = 54 Hz ,                                       ωpass2 = 2π ⋅ 54

Para ωpass2 ser a frequência de passagem por 0 dB, a magnitude deve ser 0 dB nesta frequência. Como

∣F T M A1 (jωpass2 )∣ = −38,4 dB:

               ∣F T M A2 (jωpass2 )∣dB = ∣Kp ∣dB + ∣F T M A1 (jωpass2 )∣dB = 0 dB ⇒ ∣Kp ∣dB = +38,4 dB

                                                        Kp = 1038,4/20 ⇒ Kp = 83,17 ,

                                                                                                                                             Gc2 (s) = 83,17
```

### Página 04

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202023.1%20resolucoes.pdf#page=4)

![Bode com P](figuras/resolucoes-fig-02.webp)

```text
                    Item b: controlador proporcional Kp = 83,17

                              Ki                         Ki
c) Com Gc3 (s) =                 , tem-se F T M A3 (s) =    F T M A1 (s). Daqui obtém-se:

                              s                          s
                                                                                                                                                   1
                                                  ∣F T M A3 (jω)∣dB = ∣Ki ∣dB +                                                                         + ∣F T M A1 (jω)∣dB

                                                                                                                                                  jω dB
                              ∠F T M A3 (jω) = 0° − 90° + ∠F T M A1 (jω) = ∠F T M A1 (jω) − 90°

Para M F = +60°, a fase de F T M A3 na frequência de passagem por 0 dB deve ser −120°:

        ∠F T M A3 (jωpass3 ) = −120° = −90° + ∠F T M A1 (jωpass3 ) ⇒ ∠F T M A1 (jωpass3 ) = −30°

Olhando o gráfico de fase do diagrama, nota-se que esta fase é obtida na frequência de 4 Hz:

                                                                                       fpass3 = 4 Hz ⟺ ωpass3 = 2π ⋅ 4

Nesta frequência, ∣F T M A1 (jωpass3 )∣dB = −21 dB. Para ajustar o ganho, tem-se que garantir

∣F T M A3 (jωpass3 )∣dB = 0 dB:

                                                               1
                    ∣Ki ∣dB +                                                              + (−21 dB) = 0 dB ⇒ ∣Ki ∣dB = +21 dB + ∣ωpass3 ∣dB

                                                          jωpass3 dB

                                                                                                                                                                                  21+20 log10 (2π⋅4)
                    ∣Ki ∣dB = 21 dB + 20 log10 (2π ⋅ 4) ⇒ Ki = 10                                                                                                                                          ⇒ Ki = 281,99

                                                                                                                                                                                         20

                                                                                                                                              281,99
                                                                                                                    Gc3 (s) =

                                                                                                                                                s
```

### Página 05

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202023.1%20resolucoes.pdf#page=5)

![Bode com I](figuras/resolucoes-fig-03.webp)

```text
                           Item c: controlador integral Ki = 281,99

d) As frequências de passagem das letras (b) e (c) são:

    (b) fpass2 = 54 Hz;

    (c) fpass3 = 4 Hz.

Uma frequência de passagem entre essas duas, que pode ser escolhida, é a da fase −90° da F T M A1 ,
cuja frequência é 24 Hz. Assim:

                                                                  fpass4 = 24 Hz ⟺ ωpass4 = 2π ⋅ 24

Para garantir que fpass4 seja a frequência de passagem, a magnitude da F T M A4 deve ser 0 dB, e a fase

deve ser −120° (M F = +60°):

                                ∣F T M A4 (jωpass4 )∣dB = 0 dB e ∠F T M A4 (jωpass4 ) = −120°

                                          s+z
Com F T M A4 (s) = Kp                         F T M A1 (s):

                                           s
                                                                                                         jωpass4 + z
                                ∣F T M A4 ∣dB = ∣Kp ∣dB +                                                             + ∣F T M A1 (jωpass4 )∣dB

                                                                                                           jωpass4 dB

                                                                                                                                                          −30,4 dB

                            ∠F T M A4 = 0° + ∠(jωpass4 + z) − 90° + ∠F T M A1 (jωpass4 ) = −120°

                                                                                                                                                   −90°

Equação de fase:

                               ∠(jωpass4 + z) − 90° − 90° = −120° ⇒ ∠(jωpass4 + z) = +60°

                                                              ωpass4               ω
                                           arctg (                   ) = 60° ⇒ z = pass4 ⇒ z = 87,06

                                                                                  tg(60°)

                                                                z
```

### Página 06

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202023.1%20resolucoes.pdf#page=6)

![Bode com PI](figuras/resolucoes-fig-04.webp)

```text
Equação de magnitude:

                                                                      jωpass4 + z
                                         0 = ∣Kp ∣dB +                             − 30,4 dB

                                                                        jωpass4 dB

                                                                       2
                                                                      ωpass4 + z2

                   ∣Kp ∣dB = 30,4 dB − 20 log10

                                                                                                                  = 30,4 − 1,2494 = 29,15 dB
                                                                       ωpass4

                                                                                                                       28,6768 (s + 87,06)
                     Kp = 1029,15/20 ⇒ Kp = 28,6768 ,
                                                                                             Gc4 (s) =

                                                                                                                                s

                   Item d: PI com zero em −87,06 e Kp = 28,68

Comparando os três projetos com a mesma margem de fase de 60°: o P passa por 0 dB em 54 Hz, o I em 4
Hz e o PI em 24 Hz. O PI zera o erro ao degrau (por ter integrador) e fica numa frequência de passagem
intermediária.
```

### Página 07

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202023.1%20resolucoes.pdf#page=7)

![Bode dos três projetos](figuras/resolucoes-fig-05.webp)

```text
Comparação dos três projetos com MF = 60°
```
