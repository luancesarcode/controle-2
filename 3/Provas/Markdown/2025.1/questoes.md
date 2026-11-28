# EL466 · 3ª unidade · 2025.1 · Questões

[PDF original (3 páginas)](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202025.1%20questoes.pdf) · [Resoluções do semestre](resolucoes.md) · [Índice de provas](../README.md)

Aplicada em 15/08/2025.

## Q1 · Ziegler–Nichols e LGR com os dois sinais

**4,5 pontos · PDF pp. 1–2.** Planta sem zeros, com polos em $-2$ e $-1{,}5\pm j$ e $G(0)=2$. Assuma realimentação unitária quando necessário. A Figura 1 é o degrau impresso na prova.

- **a (0,5)** Escolha o método de Ziegler–Nichols para PID e justifique com a função de transferência e o degrau.
- **b (2,5)** Aplique o método escolhido e dê $K_p,K_i,K_d$.
- **c (1,5)** Mantenha os zeros do PID, torne seu ganho global variável e esboce os LGRs para $K>0$ e $K<0$.

As tabelas de malha aberta e fechada estão no [formulário da unidade](../../../Estudo/Formulario.md#zieglernichols) e na extração das pp. 1–2.

## Q2 · P, I e PID de zero duplo por Bode

**5,5 pontos · PDF pp. 2–3.** Planta sem zeros. A Figura 2 é a FTMA com controlador e sensor unitários.

- **a (1,00)** Determine ordem, tipo, natureza do erro ao degrau e margens.
- **b (1,00)** Projete P para MF de 60°. Informe ganho e passagem.
- **c (2,00)** Projete I para MF de 60°, considerando os efeitos do integrador em fase e magnitude. Informe ganho e passagem.
- **d (1,50)** Para $G_c=K(s+z)^2/s$ e $z=\omega_c$, determine $f_c$ e o zero em rad/s para MF de 60°.

## Figuras da prova

### Figura 1

![Resposta da planta ao degrau unitário impressa na prova](figuras/questoes-fig-01.webp)

Resposta da planta ao degrau unitário impressa na prova. [PDF, p. 1](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202025.1%20questoes.pdf#page=1)

### Figura 2

![Bode da planta industrial](figuras/questoes-fig-02.webp)

Bode da planta industrial. [PDF, p. 3](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202025.1%20questoes.pdf#page=3)

## Texto extraído por página

O texto preserva a ordem das páginas. Confira no PDF as frações, os radicais, os expoentes e os símbolos que apareçam deslocados na extração.

### Página 01

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202025.1%20questoes.pdf#page=1)

```text
EL466 · ENGENHARIA DE CONTROLE 2 · UFPE/CTG/DEE

Prova da 3ª Unidade, 2025.1
Aplicada em 15/08/2025 · 2 questões

Questão 1 4,5 pontos

Considere uma planta industrial de 3ª ordem, sem zeros, com polos em −2 e −1,5 ± j e com ganho
estático igual a 2. Sua resposta ao degrau unitário é mostrada na Figura 1. Assuma realimentação unitária
quando necessário. Siga os passos:

a) · 0,5 pt baseado na função de transferência da planta e na sua resposta ao degrau unitário, responda
                 qual é o método de Ziegler-Nichols mais adequado para projetar o controlador PID heurístico.
                 Justifique sua resposta;

b) · 2,5 pt projete o controlador PID usando o método de Ziegler-Nichols mais adequado (use a Tabela 1

                 ou 2). Não esqueça de detalhar como os coeficientes de Ziegler-Nichols foram encontrados e
                 de calcular os ganhos Kp , Ki e Kd do controlador PID;

c) · 1,5 pt a partir do controlador obtido na letra (b), considere o seu ganho como uma incógnita K e

                 esboce os LGRs em função de K > 0 e K < 0.

                                 Figura 1: Resposta ao degrau unitário de uma planta industrial.

Tabela 1: método de malha aberta de Ziegler-Nichols.

  Tipo                             Kp                               Ti                                Td

                                    1
  P
                                                                    -                                 -
                                   RL
                                   0,9                               L
  PI                                                                                                  -
                                                                    0,3

                                   RL
                                   1,2
  PID
                                                                    2L                                0,5L
                                   RL
```

### Página 02

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202025.1%20questoes.pdf#page=2)

```text
Tabela 2: método de malha fechada de Ziegler-Nichols.

  Tipo                             Kp                                  Ti                             Td

  P                                0,50Kcr
                                                                       -                              -

                                                                       Pcr
  PI                               0,45Kcr                                                            -

                                                                       1,2

                                                                       Pcr                            Pcr
  PID                              0,60Kcr

                                                                        2                              8

Questão 2 5,5 pontos

Considere um sistema de controle em malha fechada contendo um controlador Gc1 (s) = 1, uma planta

industrial, G(s), com N polos e nenhum zero, um sensor H(s) = 1 e uma realimentação negativa. A FTMA
deste sistema, cujo diagrama de Bode está contido na Figura 2, representa o ponto de partida do projeto.
Siga os passos:

a) · 1,00 pt determine a ordem e o tipo da planta G(s). Para o controlador inicialmente definido,

                  Gc1 (s) = 1, avalie se o erro estacionário para uma entrada do tipo degrau unitário é nulo,

                  constante ou infinito. Determine também as margens de fase e de ganho;

b) · 1,00 pt troque o controlador Gc1 (s) = 1 por Gc2 (s) = K (proporcional). Projete K para que o

                  sistema de controle seja estável com uma margem de fase de 60°. Explicite o valor da
                  frequência de passagem (em Hz) e do ganho K obtidos;

c) · 2,00 pt troque o controlador Gc1 (s) = 1 por Gc3 (s) = K/s (integral). Sabendo que o polo na origem

                  reduz a fase em 90°, obtenha a nova frequência de passagem (em Hz) para que a margem
                  de fase continue sendo 60°. Sabendo que a inserção do polo na origem modifica a
                  magnitude em dB, calcule o novo valor de K para que a margem de fase seja respeitada na
                  nova frequência. Explicite o valor da frequência de passagem (em Hz) e do ganho K
                  obtidos;

d) · 1,50 pt a partir do projeto da letra (c), se for adicionado um zero duplo ao controlador, este vira

                  Gc4 (s) = K(s + z)2 /s (PID). Assumindo que z é escolhido para ser numericamente igual à

                  nova frequência de passagem, qual é a nova frequência de passagem (em Hz) e o zero (em
                  rad/s) para que a margem de fase continue em 60°?
```

### Página 03

[Ver página no PDF](../../EL466%20Prova%20da%203%C2%AA%20Unidade%2C%202025.1%20questoes.pdf#page=3)

```text
Figura 2: Diagrama de Bode da FTMA: planta + controlador unitário + sensor unitário.
```
