# Tema 10 · Resposta em frequência

[PDF original (28 páginas)](../Tema_10_Resposta_Frequencia.pdf) · [Índice de aulas](README.md)

## Nyquist e estabilidade

- [Pp. 3–10](#página-03). O princípio do argumento relaciona a imagem de um contorno às raízes e aos polos que ele envolve. O contorno de Nyquist abrange o semiplano direito. Para coeficientes reais, $L(-j\omega)=\overline{L(j\omega)}$. Polos sobre o eixo imaginário exigem contorno desviado.
- [Pp. 11–19](#página-11). Com $L(s)=G_c(s)G(s)H(s)$, a equação característica é $1+L(s)=0$. Contam-se voltas em torno de $-1$ na imagem do contorno por $L$. A aula usa $N=Z-P$, com voltas horárias positivas. $P$ é o número de polos de malha aberta no semiplano direito e $Z$ o número de polos de malha fechada no mesmo semiplano. Para estabilidade assintótica, exija $Z=0$, ausência de polos de malha fechada no eixo imaginário e ausência de modos instáveis ocultos por cancelamento.
- Para $P=0$, o caso usual de malha aberta estável requer $N=0$. Para $P=1$, a estabilidade exige uma volta líquida anti-horária. A passagem por $-1$ indica uma raiz na fronteira e exige análise à parte.

## Margens e projeto por Bode

- [Pp. 20–25](#página-20). Encontre $f_c$ onde a magnitude é $0$ dB e leia a fase nesse ponto. Para o cruzamento usual, $\mathrm{MF}=180^\circ+\arg L(j2\pi f_c)$. Encontre a fase $-180^\circ$ e leia a magnitude correspondente. Em dB, $\mathrm{MG}=-20\log_{10}|L(j2\pi f_\pi)|$. Sem cruzamento, indique que a frequência correspondente é indefinida. A margem é apresentada como infinita nos exemplos de prova quando não há o cruzamento pertinente. Para malha aberta com polos instáveis, atrasos ou cruzamentos múltiplos, avalie a estabilidade pelo Nyquist ou pela equação característica.
- [Pp. 26–28](#página-26). A aula cita a faixa usual de projeto de 30° a 60°, com preferência por perto de 60°, e ilustra margens no Buck-Boost. Use a relação entre margem de fase e amortecimento como aproximação de ordem baixa. Compare tempos por frequência de passagem quando as dinâmicas e margens forem comparáveis e confirme pela resposta ao degrau.
- Para treinar os procedimentos de sintonia de P, I, PI, PD e PID cobrados nas provas, use o [formulário da unidade](../../Estudo/Formulario.md#projeto-por-bode) e os [scripts complementares](README.md#scripts-matlab).

## Texto dos slides por página

A extração mantém a ordem dos slides. Use as notas acima para recuperar a notação e abra a página indicada para conferir detalhes gráficos e equações.

### Página 01

[Ver página no PDF](../Tema_10_Resposta_Frequencia.pdf#page=1)

```text
       Universidade Federal de Pernambuco – UFPE
           Centro de Tecnologia e Geociências – CTG
            Departamento de Engenharia Elétrica – DEE

Engenharia de Controle 2
Tema 10 – Resposta em Frequência: Diagramas de
  Nyquist e Bode e o Projeto de Controladores

                    Fabrício Bradaschia
```

### Página 02

[Ver página no PDF](../Tema_10_Resposta_Frequencia.pdf#page=2)

```text
                   Objetivos do Tema

Os objetivos deste tema são:
• Apresentar o diagrama de Nyquist e sua relação com a
  estabilidade de sistemas de controle;
• Apresentar o diagrama de Bode, sua relação com a estabilidade,
  com o erro nulo estacionário, com os ruídos de medição e com as
  características transitórias dos sistemas de controle;
• Utilizar o diagrama de Bode para o projeto de controladores em
  malha fechada.
```

### Página 03

[Ver página no PDF](../Tema_10_Resposta_Frequencia.pdf#page=3)

```text
                  Critério de Nyquist
O critério de estabilidade de Nyquist é um teste necessário e
suficiente para determinar a estabilidade absoluta de um sistema
linear e invariante no tempo (assim como Routh-Hurwitz).
Esse critério, definido no domínio da frequência, foi desenvolvido
pelo engenheiro Harry Nyquist em 1932 e continua sendo uma
abordagem fundamental para a investigação da estabilidade de
sistemas de controle.
 O critério de estabilidade de Nyquist se baseia em um teorema da
teoria de funções de variável complexa, conhecido como teorema
de Cauchy. Quando aplicado corretamente, o teorema é capaz de
determinar a diferença entre o número de zeros e polos no
semipleno direito 𝑠 de uma função transferência qualquer.
```

### Página 04

[Ver página no PDF](../Tema_10_Resposta_Frequencia.pdf#page=4)

![Mapeamento de Cauchy para um zero](figuras/tema-10-p04.webp)

```text
                 Critério de Nyquist
O teorema de Cauchy é aplicado para realizar o mapeamento
conforme de um contorno qualquer em um plano em um contorno
em outro plano. Na área de controle, é interessante mapear um
contorno qualquer (A) do plano 𝑠 no plano 𝐹 𝑠 (B), que é a função
de transferência sob análise. O mapeamento de um contorno para
uma função contendo um zero é (simples translação do contorno):
```

### Página 05

[Ver página no PDF](../Tema_10_Resposta_Frequencia.pdf#page=5)

![Mapeamento para um polo](figuras/tema-10-p05.webp)

```text
                  Critério de Nyquist
Ao mapear um contorno de uma função contendo um polo, cada
ponto do contorno no plano 𝑠 é mapeado numa posição recíproca:

Com isso, o contorno fica no outro semiplano imaginário, sendo que
os pontos mais distantes do polo ficarão mais próximos da origem e
vice-versa.
```

### Página 06

[Ver página no PDF](../Tema_10_Resposta_Frequencia.pdf#page=6)

![Contorno que contém um zero](figuras/tema-10-p06.webp)

```text
                 Critério de Nyquist
Ao mapear um contorno que engloba o zero de uma função, o
contorno será transladado de forma a possuir uma parte no
semiplano positivo e uma parte no semiplano negativo:

Com isso, o contorno engloba a origem no plano de 𝐹(𝑠) e gira no
mesmo sentido do contorno original.
```

### Página 07

[Ver página no PDF](../Tema_10_Resposta_Frequencia.pdf#page=7)

![Contorno que contém um polo](figuras/tema-10-p07.webp)

```text
                Critério de Nyquist
Ao mapear um contorno que engloba o polo de uma função, o
contorno recíproco também possuirá uma parte no semiplano
positivo e uma parte no semiplano negativo:

Com isso, o contorno engloba a origem no plano de 𝐹(𝑠), porém
gira no sentido contrário do contorno original, devido à
característica recíproca.
```

### Página 08

[Ver página no PDF](../Tema_10_Resposta_Frequencia.pdf#page=8)

![Contorno que contém um polo e um zero](figuras/tema-10-p08.webp)

```text
                 Critério de Nyquist
Por fim, ao mapear um contorno que engloba um zero e um polo da
função de transferência, obtém-se o seguinte contorno em 𝐹(𝑠):

Como o zero e o polo possuem efeitos contrários, acabam se
anulando. Logo, o contorno não engloba mais a origem. Assim, o
número de voltas na origem do plano de 𝐹(𝑠) depende da diferença
entre o número de zeros e polos que o contorno original engloba.
```

### Página 09

[Ver página no PDF](../Tema_10_Resposta_Frequencia.pdf#page=9)

![Contorno de Nyquist](figuras/tema-10-p09.webp)

```text
                  Critério de Nyquist
Assim, se o interesse é realizar a análise de estabilidade de um
sistema de controle, ou seja, saber quantos polos existem do lado
direto do plano 𝑠, é possível definir um contorno que englobe todo
o semiplano direito de 𝑠. A esse contorno é dado o nome de
contorno de Nyquist.
```

### Página 10

[Ver página no PDF](../Tema_10_Resposta_Frequencia.pdf#page=10)

![Diagrama polar do exemplo](figuras/tema-10-p10.webp)

```text
                 Critério de Nyquist
Ao definir o contorno de Nyquist no plano 𝑠 e fazer o mapeamento
conforme usando uma determinada função de transferência, 𝐹(𝑠),
obtém-se um contorno no plano 𝐹(𝑠) chamado de diagrama de
Nyquist ou diagrama polar.
                                    100
                      𝐹(𝑠) =
                               𝑠 + 1 𝑠/10 + 1
```

### Página 11

[Ver página no PDF](../Tema_10_Resposta_Frequencia.pdf#page=11)

```text
                   Critério de Nyquist
Uma forma simples de esboçar o diagrama de Nyquist é substituir 𝑠
por 𝑗𝜔 em 𝐹(𝑠) e fazer a variável 𝜔 variar de −∞ até +∞, Em
outras palavras:

     𝐹 𝑠 = 𝑗𝜔 ቚ               = ℜ 𝐹 𝑗𝜔   + 𝑗ℑ 𝐹 𝑗𝜔 ቚ
                  𝜔∈(−∞,+∞)                            𝜔∈(−∞,+∞)

Assim, basta plotar a parte real e imaginária de 𝐹 𝑗𝜔 no plano ℜ −
ℑ, fazendo 𝜔 variar de (−∞, +∞).
Neste caso, o número de voltas que o diagrama dará na origem do
plano, 𝑁, é calculado pela subtração do número de zeros, 𝑍, de
𝐹(𝑠) no semiplano positivo de 𝑠 pelo número de polos, 𝑃, de 𝐹(𝑠)
no semiplano positivo de 𝑠. Em resumo:

                𝑁 > 0 𝑁 𝑣𝑜𝑙𝑡𝑎𝑠 𝑛𝑜 𝑠𝑒𝑛𝑡𝑖𝑑𝑜 ℎ𝑜𝑟á𝑟𝑖𝑜
    𝑁 =𝑍−𝑃 ⇒ቊ
             𝑁 < 0 𝑁 𝑣𝑜𝑙𝑡𝑎𝑠 𝑛𝑜 𝑠𝑒𝑛𝑡𝑖𝑑𝑜 𝑎𝑛𝑡𝑖 − ℎ𝑜𝑟á𝑟𝑖𝑜
```

### Página 12

[Ver página no PDF](../Tema_10_Resposta_Frequencia.pdf#page=12)

```text
                  Critério de Nyquist
É possível esboçar o diagrama de Nyquist da função de transferência
em malha fechada, 𝑇(𝑠), e definir o número de polos do lado direito
do plano 𝑠 pela análise do número de voltas na origem e o número
de zeros do lado direito do plano 𝑠, ou seja: 𝑃 = 𝑍 − 𝑁.
Entretanto, essa abordagem não é a mais indicada quando se quer
avaliar como o diagrama de Nyquist se comporta em função da
variação de um ganho 𝐾 do controlador, já que sabemos que
variação de 𝐾 afeta a posição de todos os polos em malha fechada
de 𝑇(𝑠).
O mais indicado é se fosse possível fazer a mesma análise do
diagrama de Nyquist e número de polos do lado direto do plano 𝑠,
porém estando o ganho 𝐾 como elemento multiplicador da função.
```

### Página 13

[Ver página no PDF](../Tema_10_Resposta_Frequencia.pdf#page=13)

```text
                 Critério de Nyquist
Nesta nova abordagem, ao variar 𝐾, o diagrama de Nyquist variará
de forma comportada e conseguiremos ter sensibilidade do
momento em que o diagrama passa a envolver a origem ou deixa de
envolver a origem, indicando o limiar da estabilidade.
O primeiro passo dessa nova abordagem é mudamos o foco de
atenção da função 𝑇(𝑠) para o polinômio característico de 𝑇(𝑠), ou
seja, Δ(𝑠). Em outras palavras:

               𝐺𝑐 𝑠 𝐺 𝑠        𝐺𝑐 𝑠 𝐺 𝑠    𝐺𝑐 𝑠 𝐺 𝑠
    𝑇ถ𝑠 =                   =            =
   𝐹𝑇𝑀𝐹(𝑠)
           1 + 𝐺𝑐 𝑠 𝐺 𝑠 𝐻(𝑠) 1 + 𝐹𝑇𝑀𝐴(𝑠)      Δ(𝑠)
                     𝐹𝑇𝑀𝐴(𝑠)
```

### Página 14

[Ver página no PDF](../Tema_10_Resposta_Frequencia.pdf#page=14)

```text
                  Critério de Nyquist
Considere que 𝐺𝑐 𝑠 , 𝐺 𝑠 𝑒 𝐻(𝑠) são representados por uma razão
de polinômios, ou seja:
               𝑁𝐺𝑐 (𝑠)           𝑁𝐺 𝑠             𝑁𝐻 𝑠
        𝐺𝑐 𝑠 =             𝐺 𝑠 =            𝐻 𝑠 =
               𝐷𝐺𝑐 (𝑠)           𝐷𝐺 𝑠             𝐷𝐻 𝑠
Assim, o polinômio característico, Δ(𝑠), pode ser representado por:
                                   𝑁𝐺𝑐 (𝑠) 𝑁𝐺 𝑠 𝑁𝐻 𝑠
      Δ 𝑠 = 1 + 𝐺𝑐 𝑠 𝐺 𝑠 𝐻 𝑠 = 1 +
                                   𝐷𝐺𝑐 (𝑠) 𝐷𝐺 𝑠 𝐷𝐻 𝑠
                       𝐹𝑇𝑀𝐴

               𝐷𝐺𝑐 𝑠 𝐷𝐺 𝑠 𝐷𝐻 𝑠 + 𝑁𝐺𝑐 𝑠 𝑁𝐺 𝑠 𝑁𝐻 𝑠
         Δ 𝑠 =
                        𝐷𝐺𝑐 𝑠 𝐷𝐺 𝑠 𝐷𝐻 𝑠
```

### Página 15

[Ver página no PDF](../Tema_10_Resposta_Frequencia.pdf#page=15)

```text
                  Critério de Nyquist
Observe que os zeros de Δ(𝑠) são os polos da FTMF, 𝑇(𝑠), que
definem a estabilidade do sistema de controle. Já os polos de Δ(𝑠)
são os polos da FTMA, 𝐺𝑐 𝑠 𝐺 𝑠 𝐻(𝑠), que são conhecidos.
Assim, é possível traçar o diagrama de Nyquist de Δ(𝑠) e avaliar o
número de voltas dadas na origem, 𝑁 (horário, positivo, anti-
horário, negativo). Como, em geral, os polos da FTMA estão no
semiplano negativo de 𝑠, 𝑃 = 0. Assim, o número de zeros de Δ(𝑠)
no semiplano positivo 𝑠, que representa a quantidade de polos
instáveis da FTMF é igual ao número de voltas, ou seja:
                               𝑍=𝑁
Se o diagrama não circular a origem, 𝑍 é nulo e o sistema é estável.
Se o diagrama circular a origem, 𝑍 é não-nulo e o sistema é instável.
```

### Página 16

[Ver página no PDF](../Tema_10_Resposta_Frequencia.pdf#page=16)

```text
                 Critério de Nyquist
Entretanto, o ganho 𝐾 do controlador ainda não aparece de forma
explícita no polinômio característico Δ(𝑠). Assim, o segundo passo
dessa nova abordagem é mudarmos o foco de Δ(𝑠) para a FTMA, já
que:
Δ 𝑠 = 1 + 𝐹𝑇𝑀𝐴 𝑠 → 𝐹𝑇𝑀𝐴 𝑠 = 𝐺𝑐 𝑠 𝐺 𝑠 𝐻(𝑠) = Δ 𝑠 − 1
Na equação da FTMA, o ganho 𝐾 do controlador aparece de forma
explícita. Além disso, a diferença da FTMA para Δ 𝑠 é uma simples
translação de −1.
Em outras palavras, o número de voltas, 𝑁, que o diagrama de
Nyquist de Δ 𝑠 dá em volta da origem equivale ao número de
voltas , 𝑁, que o diagrama de Nyquist da 𝐹𝑇𝑀𝐴 𝑠 dá em torno do
ponto −1. A vantagem é que 𝐾 está explícito na 𝐹𝑇𝑀𝐴 𝑠 .
```

### Página 17

[Ver página no PDF](../Tema_10_Resposta_Frequencia.pdf#page=17)

```text
                 Critério de Nyquist
Assim, 𝑁 é o número de voltas (sentido horário, 𝑁 > 0 | sentido
anti-horário, 𝑁 < 0) que o diagrama de Nyquist de Δ(𝑠) dá em
torno da origem ou que o diagrama de Nyquist da 𝐹𝑇𝑀𝐴 𝑠 =
𝐺𝑐 𝑠 𝐺 𝑠 𝐻(𝑠) dá em torno do ponto −1. Porém, para ambos os
diagramas a relação permanece a mesma:

              𝑁 > 0 𝑁 𝑣𝑜𝑙𝑡𝑎𝑠 𝑛𝑜 𝑠𝑒𝑛𝑡𝑖𝑑𝑜 ℎ𝑜𝑟á𝑟𝑖𝑜
  𝑁 =𝑍−𝑃 ⇒ቊ
           𝑁 < 0 𝑁 𝑣𝑜𝑙𝑡𝑎𝑠 𝑛𝑜 𝑠𝑒𝑛𝑡𝑖𝑑𝑜 𝑎𝑛𝑡𝑖 − ℎ𝑜𝑟á𝑟𝑖𝑜
Sendo que 𝑍 representa a quantidade de polos instáveis da FTMF e
𝑃 representa a quantidade de polos instáveis da FTMA.
Em geral, os polos da FTMA são estáveis, ou seja, 𝑃 = 0. Assim, a
quantidade de polos instáveis da FTMF é igual a:
 𝑍 = 𝑁 (𝑁 é o número de voltas do diagrama em torno de − 1)
```

### Página 18

[Ver página no PDF](../Tema_10_Resposta_Frequencia.pdf#page=18)

```text
                 Critério de Nyquist
O passo-a-passo necessário para avaliar a estabilidade de um
sistema de controle usando o critério de Nyquist é visto abaixo:
1) Define-se o valor de 𝑃 , que representa número de polos
   instáveis da FTMA, 𝐺𝑐 𝑠 𝐺 𝑠 𝐻(𝑠). Em geral, 𝑃 = 0;
2) Esboce o diagrama de Nyquist da FTMA, 𝐺𝑐 𝑠 𝐺 𝑠 𝐻(𝑠), e
   determine o valor de 𝑁, que é a quantidade de voltas que o
   diagrama faz em torno do ponto −1. Sentido horário, 𝑁 > 0.
   Sentido anti-horário, 𝑁 < 0;
3) O número de polos instáveis da FTMF é igual a 𝑍 = 𝑁 + 𝑃.
   Como, em geral, 𝑃 = 0, então 𝑍 = 𝑁. Se o diagrama circulou o
   ponto −1, 𝑁 ≠ 0 e o sistema é instável. Se não circulou, 𝑁 = 0
   e o sistema é estável.
```

### Página 19

[Ver página no PDF](../Tema_10_Resposta_Frequencia.pdf#page=19)

![Exemplo de contorno e voltas no ponto −1](figuras/tema-10-p19.webp)

```text
                  Critério de Nyquist
Abaixo temos um simples exemplo do diagrama de Nyquist da FTMA
cujo polinômio característico possui dois zeros no semiplano direito
de 𝑠 (dois polos instáveis na FTMF) e três polos no semiplano
esquerdo de 𝑠 (três polos estáveis na FTMA):
```

### Página 20

[Ver página no PDF](../Tema_10_Resposta_Frequencia.pdf#page=20)

```text
         Margens de Fase e de Ganho
Após entender como o critério de Nyquist é usado para analisar a
estabilidade de sistemas lineares e invariantes no tempo, é
importante definir duas medidas que quantificam o quanto estável
é um sistema, ou seja, quantificam a estabilidade relativa do
sistema de controle.
É importante deixar claro que ambas as medidas são definidas no
diagrama de Nyquist da FTMA, 𝐺𝑐 𝑠 𝐺 𝑠 𝐻(𝑠). Assume-se que não
há polos instáveis na FTMA, ou seja, qualquer volta que o diagrama
der no ponto −1 já determina um sistema instável.
Assim, uma medida define o ganho máximo que a FTMA pode ter
para se chegar no limite da estabilidade, enquanto a outra medida
define o quanto a fase da FTMA pode atrasar para se chegar no
limite da estabilidade.
```

### Página 21

[Ver página no PDF](../Tema_10_Resposta_Frequencia.pdf#page=21)

```text
         Margens de Fase e de Ganho
Assim, a Margem de Ganho (Gain Margin), 𝐺𝑀 , é a variação no
ganho da FTMA, expressa em decibéis (dB), requerida para tornar o
sistema de controle em malha fechada instável.
A Margem de Fase (Phase Margin), 𝜙𝑀 , é a variação na defasagem
da FTMA, expressa em graus, requerida para tornar o sistema de
controle em malha fechada instável.
A margem de ganho é calculada ao subtrair o ganho do ponto −1
(0 𝑑𝐵) do ganho do diagrama de Nyquist ao cruzar o eixo real
negativo (que possui fase de 180° ). Assim, se a FTMA for
amplificada por um fator de 𝐺𝑀 , esse cruzamento no eixo real
negativo irá coincidir com o ponto −1 , tornando o sistema
marginalmente estável.
```

### Página 22

[Ver página no PDF](../Tema_10_Resposta_Frequencia.pdf#page=22)

```text
         Margens de Fase e de Ganho
De forma similar, a margem de fase é calculada no ponto em que o
diagrama de Nyquist cruza o círculo unitário (de ganho 1, 0𝑑𝐵). A
diferença entre a fase deste ponto de cruzamento com o círculo
unitário e −180° define a margem de fase em graus.
Assim, se as margens de ganho e de fase de um sistema forem
positivas, significa que o sistema é estável, já que o diagrama de
Nyquist dá uma volta dentro do círculo unitário, não circulando o
ponto −1.
Por outro lado, se a margem de ganho ou de fase de um sistema for
negativa, significa que o sistema é instável, já que o diagrama de
Nyquist dá uma volta fora do círculo unitário, englobando o ponto
− 1.
```

### Página 23

[Ver página no PDF](../Tema_10_Resposta_Frequencia.pdf#page=23)

![Margens no diagrama de Nyquist](figuras/tema-10-p23.webp)

```text
          Margens de Fase e de Ganho
Esses conceitos ficam mais claros de forma gráfica:
```

### Página 24

[Ver página no PDF](../Tema_10_Resposta_Frequencia.pdf#page=24)

```text
         Margens de Fase e de Ganho
Já se sabe que o diagrama de Nyquist é um diagrama polar (eixos
real e imaginário) que representa os valores de 𝐹(𝑠) quando 𝑠 = 𝑗𝜔
e 𝜔 ∈ −∞, +∞ .
Similarmente, o diagrama de Bode representa o módulo de 𝐹(𝑠)
quando 𝑠 = 𝑗𝜔 e 𝜔 ∈ 0, +∞ , representado em dB, e a fase de
𝐹(𝑠) quando 𝑠 = 𝑗𝜔 e 𝜔 ∈ 0, +∞ , representado em graus.
Logo, existe uma correlação direta entre ambos os diagramas. Se
considerarmos a metade do diagrama de Nyquist que corresponde a
𝜔 > 0 e calcularmos o módulo (dB) e a fase de cada ponto do
contorno, que representa um valor específico de 𝜔 > 0, obtemos o
esboço do diagrama de Bode (módulo e fase). Por esse motivo, é
possível também determinar as margens de ganho e de fase de um
sistema de controle a partir do diagrama de Bode da sua FTMA.
```

### Página 25

[Ver página no PDF](../Tema_10_Resposta_Frequencia.pdf#page=25)

![Margens no diagrama de Bode](figuras/tema-10-p25.webp)

```text
          Margens de Fase e de Ganho
Esses conceitos ficam mais claros de forma gráfica:
```

### Página 26

[Ver página no PDF](../Tema_10_Resposta_Frequencia.pdf#page=26)

```text
         Margens de Fase e de Ganho
Em geral, se considera um bom valor de projeto adotar uma
margem de fase, 𝜙𝑀 , entre 𝟑𝟎° e 𝟔𝟎° (preferência, próx. de 60°).
Margens de fase inferiores a 30° refletem sistemas com polos
dominantes bastante oscilatórios, com sobressinal excessivo, além
de estarem próximos da instabilidade. Por outro lado, margens de
fase bem superiores a 60° refletem sistemas muito amortecidos,
com tempo de acomodação elevados.
Em um sistema de 2ª ordem, existe uma regra de ouro que relaciona
o coeficiente de amortecimento, 𝜁, com a margem de fase, 𝜙𝑀 :
                          𝜁 ≅ 𝜙𝑀 /100
Assim, para uma FTMA de 2ª ordem-padrão, é desejável 𝜁 ≅ 0,69
(mínimo 𝑇𝑠 ), que se refere a 𝜙𝑀 ≅ 65°.
```

### Página 27

[Ver página no PDF](../Tema_10_Resposta_Frequencia.pdf#page=27)

![Nyquist do conversor Buck-Boost](figuras/tema-10-p27.webp)

```text
         Margens de Fase e de Ganho
Considerando o exemplo do conversor Buck-Boost, as margens de
ganho e de fase são vistas no diagrama de Nyquist abaixo:
```

### Página 28

[Ver página no PDF](../Tema_10_Resposta_Frequencia.pdf#page=28)

![Bode do conversor Buck-Boost](figuras/tema-10-p28.webp)

```text
         Margens de Fase e de Ganho
Considerando o exemplo do conversor Buck-Boost, as margens de
ganho e de fase são vistas no diagrama de Bode abaixo:
```
