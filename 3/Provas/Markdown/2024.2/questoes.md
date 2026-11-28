# EL466 · 3ª unidade · 2024.2 · Questões

[PDF original (2 páginas)](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202024.2%20questoes.pdf) · [Resoluções do semestre](resolucoes.md) · [Índice de provas](../README.md)

Aplicada em 09/04/2025.

## Q1 · Projeto de PI por polos-alvo

**5,0 pontos · PDF p. 1.** Pela Figura 1, $G(s)=100/[(s+5)(s+10)(s+15)]$, com realimentação unitária. Use $G_c=K(s+z)/s$ para erro nulo ao degrau.

- **a (2,0)** Use exclusivamente refinamento do LGR para um polo duplo com resposta criticamente amortecida e $T_s(2\%)=2{,}45$ s. Dê $z$ e $K$.
- **b (2,0)** Use exclusivamente refinamento do LGR para um par subamortecido com $M_p=5\%$ e $T_s(2\%)=1{,}5105$ s. Dê $z$ e $K$.
- **c (1,0)** Esboce os dois LGRs e avalie a hipótese de polos dominantes.

## Q2 · Identificação e comparação de P, I e PI

**5,0 pontos · PDF pp. 1–2.** Planta tipo 0, três polos, sem zeros, e sensor unitário. A Figura 2 sobrepõe as FTMAs de três controladores.

- **a–c (1,0 cada)** Identifique respectivamente P, I e PI. Calcule MF, MG e passagem e discuta estabilidade.
- **d (1,0)** Selecione o projeto com menor $T_s$.
- **e (1,0)** Selecione o projeto com menor $T_s$ entre os que zeram o erro ao degrau.

## Figuras da prova

### Figura 1

![Diagrama do controle de densidade](figuras/questoes-fig-01.webp)

Diagrama do controle de densidade. [PDF, p. 1](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202024.2%20questoes.pdf#page=1)

### Figura 2

![Bode das três FTMAs identificadas como x, y e z](figuras/questoes-fig-02.webp)

Bode das três FTMAs identificadas como x, y e z. [PDF, p. 2](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202024.2%20questoes.pdf#page=2)

## Texto extraído por página

O texto preserva a ordem das páginas. Confira no PDF as frações, os radicais, os expoentes e os símbolos que apareçam deslocados na extração.

### Página 01

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202024.2%20questoes.pdf#page=1)

```text
EL466 · ENGENHARIA DE CONTROLE 2 · UFPE/CTG/DEE

Prova da 3ª Unidade, 2024.2
Aplicada em 09/04/2025 · 2 questões

Questão 1 5,0 pontos

Considere o sistema de controle da densidade de um processo industrial visto na Figura 1. Para alcançar
erro nulo estacionário para entradas em degrau tendo dois graus de liberdade (K e z ), o projetista escolheu
o controlador do tipo PI. Siga os passos:

a) · 2,0 pt usando exclusivamente as regras de refinamento do LGR, encontre o valor numérico do zero
                 em −z e do ganho K que faça o sistema de controle ter um par de polos de resposta
                 criticamente amortecida com Ts (2%) = 2,45 s;

b) · 2,0 pt usando exclusivamente as regras de refinamento do LGR, encontre o valor numérico do zero

                 em −z e do ganho K que faça o sistema de controle ter um par de polos de resposta
                 subamortecida com Mp (%) = 5% e Ts (2%) = 1,5105 s;

c) · 1,0 pt considerando os controladores encontrados nas letras (a) e (b), assuma o ganho K de cada

                 um como incógnita e esboce os dois LGRs. Pelos esboços, é possível afirmar que a hipótese
                 de dominância dos polos usados nos projetos é válida? Explique sua resposta.

                 Figura 1: Diagrama de blocos do sistema de controle da densidade de um processo industrial.

Questão 2 5,0 pontos

Considere um sistema de controle em malha fechada contendo uma planta industrial, G(s), com três polos
e nenhum zero, sendo tipo 0, um sensor H(s) unitário e uma realimentação negativa. O projetista
determinou três diferentes controladores para esse sistema: P, I e PI. Os diagramas de Bode contendo as
FTMAs desses três sistemas podem ser vistos na Figura 2. Siga os passos:

a) · 1,00 pt das três FTMAs apresentadas, qual contém o controlador P? Justifique sua resposta.

                  Encontre as margens de fase e ganho e responda sobre a estabilidade. Encontre a
                  frequência de passagem;
```

### Página 02

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202024.2%20questoes.pdf#page=2)

```text
b) · 1,00 pt das três FTMAs apresentadas, qual contém o controlador I? Justifique sua resposta.

                   Encontre as margens de fase e ganho e responda sobre a estabilidade. Encontre a
                   frequência de passagem;

c) · 1,00 pt das três FTMAs apresentadas, qual contém o controlador PI? Justifique sua resposta.

                   Encontre as margens de fase e ganho e responda sobre a estabilidade. Encontre a
                   frequência de passagem;

d) · 1,00 pt considerando como único requisito de projeto ter o menor Ts (2%), qual dos três sistemas de

                   controle é o melhor? Justifique sua resposta;

e) · 1,00 pt considerando como requisitos de projeto ter erro nulo estacionário para entradas e degrau,

                   com o menor Ts (2%) possível, qual dos três sistemas de controle é o melhor? Justifique sua

                   resposta.

               Figura 2: Diagrama de Bode das FTMAs contendo a planta, o sensor unitário e os três controladores.
```
