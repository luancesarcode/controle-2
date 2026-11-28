# EL466 · 3ª unidade · 2024.1 · Questões

[PDF original (2 páginas)](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202024.1%20questoes.pdf) · [Resoluções do semestre](resolucoes.md) · [Índice de provas](../README.md)

Aplicada em 16/08/2024.

## Q1 · LGR e PI de controle de altitude

**4,0 pontos · PDF p. 1.** A planta da Figura 1 é $100/[s(s+30)]$ com realimentação unitária. O PI $K(s+z)/s$ acrescenta um integrador para rastrear rampa.

- **a (1,5)** Posicione o zero para polo duplo em $-7{,}5$.
- **b (1,0)** Para esse zero, obtenha os pontos reais de entrada e saída e seus ganhos.
- **c (0,7)** Esboce o LGR.
- **d (0,8)** Entre as configurações com polos reais iguais, identifique a que tende a ser mais rápida.

## Q2 · P, I e PI no Bode

**6,0 pontos · PDF pp. 1–2.** Planta sem zeros. A Figura 2 mostra $G(s)$ com controlador e sensor unitários.

- **a (1,50)** Determine ordem, tipo, erro estacionário ao degrau unitário e margens iniciais.
- **b (1,00)** Projete P para MF de 60°. Informe ganho e passagem.
- **c (1,50)** Projete I para a mesma MF. Informe ganho e passagem.
- **d (2,00)** Com um PI de zero em $-6\pi$ e passagem em 3 Hz, determine o ganho e a MF. Compare a rapidez dos projetos que zeram o erro ao degrau.

## Figuras da prova

### Figura 1

![Diagrama do controle de altitude do drone](figuras/questoes-fig-01.webp)

Diagrama do controle de altitude do drone. [PDF, p. 1](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202024.1%20questoes.pdf#page=1)

### Figura 2

![Bode da planta industrial](figuras/questoes-fig-02.webp)

Bode da planta industrial. [PDF, p. 2](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202024.1%20questoes.pdf#page=2)

## Texto extraído por página

O texto preserva a ordem das páginas. Confira no PDF as frações, os radicais, os expoentes e os símbolos que apareçam deslocados na extração.

### Página 01

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202024.1%20questoes.pdf#page=1)

```text
EL466 · ENGENHARIA DE CONTROLE 2 · UFPE/CTG/DEE

Prova da 3ª Unidade, 2024.1
Aplicada em 16/08/2024 · 2 questões

Questão 1 4,0 pontos

Considere o sistema de controle da altitude de um drone visto na Figura 1. Para alcançar erro nulo
estacionário para entradas em rampa tendo dois graus de liberdade (K e z ), o projetista escolheu o
controlador do tipo PI. Siga os passos:

a) · 1,5 pt usando as regras de refinamento do LGR, encontre o valor numérico do zero em −z que faça
                 o LGR ter dois polos reais e iguais na posição −7,5;

b) · 1,0 pt usando o valor de z encontrado na letra (a), determine todos os pontos de entrada e saída no

                 eixo real do LGR, incluindo o valor de K de cada um desses pontos;

c) · 0,7 pt baseado nas respostas das letras (a) e (b), esboce o LGR;

d) · 0,8 pt baseado no LGR esboçado na letra (c), responda: de todos os pontos do LGR que possuem
                 pares de polos reais e iguais, qual fornecerá a resposta em malha fechada mais rápida.

                           Figura 1: Diagrama de blocos do sistema de controle de altitude de um drone.

Questão 2 6,0 pontos

Considere um sistema de controle em malha fechada contendo um controlador Gc1 (s) = 1, uma planta

industrial, G(s), com N polos e nenhum zero, um sensor H(s) = 1 e uma realimentação negativa. A FTMA
deste sistema, cujo diagrama de Bode está contido na Figura 2, representa o ponto de partida do projeto.
Siga os passos:

a) · 1,50 pt determine a ordem e o tipo da planta G(s). Para o controlador inicialmente definido,

                  Gc1 (s) = 1, calcule o erro estacionário para uma entrada do tipo degrau unitário. Calcule

                  também as margens de fase e de ganho;

b) · 1,00 pt troque o controlador Gc1 (s) = 1 por Gc2 (s) = Kp (proporcional). Projete Kp para que o

                  sistema de controle seja estável com uma margem de fase de 60°. Explicite o valor da
                  frequência de passagem (em Hz) e do ganho Kp obtidos;
```

### Página 02

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202024.1%20questoes.pdf#page=2)

```text
c) · 1,50 pt troque o controlador Gc1 (s) = 1 por Gc3 (s) = Ki /s (integral). Projete Ki para que o sistema

                  de controle tenha a mesma margem de fase da letra (b). Explicite o valor da frequência de
                  passagem (em Hz) e do ganho Ki obtidos;

d) · 2,00 pt troque o controlador Gc1 (s) = 1 por Gc4 (s) = Kp (s + z)/s (proporcional-integral). O

                  projetista escolheu posicionar o zero em −z = −2π ⋅ 3 e ajustou o ganho Kp de forma que a

                  frequência de passagem fosse igual a 3 Hz. Determine o ganho Kp ajustado pelo projetista e

                  a margem de fase obtida no final? Dentre os sistemas de controle com erro nulo estacionário
                  para o degrau, qual possui dinâmica mais rápida e porquê?

                 Figura 2: Diagrama de Bode da FTMA contendo a planta + o controlador e o sensor unitários.
```
