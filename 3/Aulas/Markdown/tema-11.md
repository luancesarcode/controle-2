# Tema 11 · Aspectos práticos de sistemas de controle

[PDF original (77 páginas)](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf) · [Índice de aulas](README.md)

## Atraso e aproximação de Padé

[Pp. 4–10](#página-04). Um atraso $t_d$ vira $e^{-st_d}$. Em $s=j2\pi f$, preserva o módulo e adiciona fase $-360^\circ f t_d$. Com $x=st_d$:

- A aproximação de Padé de ordem 1 é $(1-x/2)/(1+x/2)$.
- A aproximação de Padé de ordem 2 é $(1-x/2+x^2/12)/(1+x/2+x^2/12)$.
- Com $f_d=1/t_d$, o critério da aula usa $f_c\lesssim f_d/100$ para estimar se o atraso é pequeno e $f_c$ entre $f_d/100$ e $f_d/10$ para usar Padé de 1ª ordem. Perto ou acima de $f_d/10$, avalie a fase do atraso diretamente e considere o modelo exato, uma aproximação validada de ordem superior ou a compensação apropriada. O texto de $f_d$ nas pp. 7–8 está rotulado em kHz com valores numéricos em Hz. Para $15\,\mu\mathrm{s}$, $f_d=66{,}67$ kHz. Para $150\,\mu\mathrm{s}$, $f_d=6{,}67$ kHz.

## Princípio do modelo interno

[Pp. 11–14](#página-11). Em realimentação unitária, $E(s)=R(s)/(1+G_c(s)G(s))$. Para erro estacionário nulo e malha internamente estável, o ramo direto precisa conter os modos não amortecidos do sinal que se quer acompanhar ou rejeitar na configuração analisada. Para degrau e rampa, os modelos são $1/s$ e $1/s^2$. Para senoide de frequência $\omega_0$, inclua o par $\pm j\omega_0$, correspondente ao fator $s^2+\omega_0^2$ no denominador.

## Saturação e anti-windup

[Pp. 15–23](#página-15). O atuador satura quando o comando ultrapassa seu limite. Um integrador submetido a erro persistente pode acumular estado mesmo com a ação saturada, prolongando o transitório e ampliando o sobressinal. O clamping mostrado nas pp. 20–21 compara o sinal antes e depois da saturação. Se forem diferentes, a entrada do integrador vai a zero e seu estado fica congelado. Quando voltam a coincidir, a integração é retomada. No Buck da aula, o sobressinal passa de $13{,}25$ V para $1{,}85$ V e $T_s$ de $21{,}67$ ms para $13{,}75$ ms no critério de 1%.

## Cascata, Buck e feedforward

- [Pp. 24–31](#página-24). Uma estrutura com duas malhas precisa de pelo menos duas dinâmicas/variáveis de estado, uma secundária para a malha interna e outra primária para a externa. Projete de dentro para fora. A malha externa gera a referência da variável secundária, e cada malha interna deve ser pelo menos uma década mais rápida que a adjacente externa, conforme a regra da disciplina.
- [Pp. 32–37](#página-32). O Buck em malha simples controla a tensão de saída pela razão cíclica. O modelo linearizado em condução contínua obedece a $Ls\hat i_L=D\hat v_g+V_g\hat d-\hat v$ e $(Cs+1/R)\hat v=\hat i_L$. O PI foi ajustado para referência e perturbação do tipo degrau e para uma passagem da ordem de centenas de Hz.
- [Pp. 38–49](#página-38). No projeto em cascata, a malha interna controla $i_L$ pela razão cíclica. Considere $v_g$ fixo para o projeto da malha de corrente. $V(s)$ entra como perturbação medida, e somar $V(s)/V_g$ à razão cíclica compensa esse termo no modelo. Após o feedforward, usa-se $I_L(s)/D(s)\approx V_g/(Ls)$ para projeto local. A malha de tensão usa $V/I_L=R/(1+sRC)$, com a malha de corrente fechada. A aula usa cerca de $4{,}63$ kHz na interna e $463$ Hz na externa.
- [Pp. 50–51](#página-50). A cascata permite impor dinâmica e limite à corrente, além de controlar tensão. Compare custo e complexidade de duas malhas com a solução de malha simples. Na justificativa de prova, relacione a escolha à energia armazenada em regime nominal e à necessidade de proteger variáveis internas.

## Ferramentas MATLAB

[Pp. 52–77](#página-52). A aula apresenta análise gráfica de sistemas lineares, ajuste manual em LGR/Bode, sintonia automática e otimização. Nos [exercícios 3 e 4](#página-62), projete um PI para planta de polo em $-100$, ganho estático $1/100$, erro nulo ao degrau, $M_p<3\%$ e $T_s(2\%)<20$ ms. As pp. 62–65 mostram o ajuste manual e as pp. 70–73, a otimização.

## Texto dos slides por página

A extração mantém a ordem dos slides. Use as notas acima para recuperar a notação e abra a página indicada para conferir detalhes gráficos e equações.

### Página 01

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=1)

```text
     Universidade Federal de Pernambuco – UFPE
         Centro de Tecnologia e Geociências – CTG
          Departamento de Engenharia Elétrica – DEE

Engenharia de Controle 2
 Tema 11 – Aspectos Práticos de Sistemas de
                 Controle

                  Fabrício Bradaschia
```

### Página 02

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=2)

```text
                  Objetivos do Tema

Os objetivos deste tema são:
• Apresentar como modelar atrasos de sistemas de controle, o
  impacto que geram na estabilidade e quando podem ser
  desprezados;
• Apresentar o Princípio do Modelo Interno (IMP) e sua relação
  com o erro nulo estacionário para outros tipos de entrada;
• Apresentar a saturação (não-linearidade) em sistemas de
  controle em malha fechada, o efeito windup e as estratégias anti-
  windup;
```

### Página 03

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=3)

```text
                  Objetivos do Tema

Os objetivos deste tema são (continuação):
• Apresentar o conceito do controle em cascata, como ele pode ser
  útil para projetar sistemas de controle de ordem superior e a
  regra de ouro de projeto;
• Apresentar o conceito de controle antecipatório (feedforward)
  para compensação das perturbações medidas;
• Apresentar ferramentas gráficas de controle no MATLAB.
```

### Página 04

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=4)

```text
              Modelagem dos Atrasos
Alguns processos, atuadores e controladores podem gerar atrasos
capazes de impactar no desempenho do sistema de controle em
malha fechada se forem desprezados. Esse atraso, 𝑡𝑑 , pode ser
modelado em Laplace como a seguinte função transferência:
                    Atraso 𝑡𝑑 → 𝑇𝑑 𝑠 = 𝑒 −𝑡𝑑 𝑠
Observe que o modelo do atraso é uma função exponencial.
Entretanto, as ferramentas de análise e projeto de controladores
são aplicáveis somente para funções de transferência do tipo divisão
de polinômios, com polos e zeros.
Para resolver esse problema, o matemático Henri Eugène Padé
desenvolveu uma ferramenta para encontrar a melhor aproximação
de uma função qualquer por uma função racional, como é o caso da
divisão de polinômios.
```

### Página 05

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=5)

```text
             Modelagem dos Atrasos
Ao aplicar essa ferramenta na função exponencial do atraso,
encontra-se o que chamamos de aproximação de Padé para o
atraso. Quanto maior a ordem da aproximação, mais próxima ela
será do atraso real. Porém, quanto maior a ordem, maior a ordem
do polinômio resultante. Em controle, é usual usar a aproximação
de Padé de 1ª ou 2ª ordens:
                                                1 − 𝑠𝑡𝑑 /2
                1ª ordem → 𝑇𝑑 𝑠    = 𝑒 −𝑡𝑑𝑠 ≅
                                                1 + 𝑠𝑡𝑑 /2

                                      1 − 𝑠𝑡  /2 + 𝑠 2 𝑡 2 /12
                                            𝑑           𝑑
           2ª ordem → 𝑇𝑑 𝑠 = 𝑒 −𝑡𝑑𝑠 ≅
                                      1 + 𝑠𝑡𝑑 /2 + 𝑠 2 𝑡𝑑2 /12

Aproximações de Padé de ordens elevadas costumam produzir
polinômios com polos de alta sensibilidade, devendo ser evitadas.
```

### Página 06

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=6)

![Resposta ao degrau do atraso e aproximações de Padé](figuras/tema-11-p06.webp)

```text
Modelagem dos Atrasos
```

### Página 07

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=7)

![Bode com atraso de 15 μs](figuras/tema-11-p07.webp)

```text
Modelagem dos Atrasos

                      𝑡𝑑 = 15 𝜇𝑠
                  𝑓𝑑 = 66.666,66 𝑘𝐻𝑧
                𝐶𝑜𝑛𝑡𝑟𝑜𝑙𝑒 𝑃: 𝐾𝑝 = −0,002

                Essa mudança de fase causada
                pelo atraso pode gerar
                instabilidade caso a banda de
                passagem do sistema de
                controle for elevada ou se o
                atraso for alto.

                A aproximação de Padé de 1ª
                ordem representou bem o
                sistema para 𝑓 ≤ 𝑓𝑑 /10.

                O atraso pode ser desprezado
                para 𝑓 ≤ 𝑓𝑑 /100.
```

### Página 08

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=8)

![Bode com atraso de 150 μs](figuras/tema-11-p08.webp)

```text
Modelagem dos Atrasos

                      𝑡𝑑 = 150 𝜇𝑠
                   𝑓𝑑 = 6.666,66 𝑘𝐻𝑧
                𝐶𝑜𝑛𝑡𝑟𝑜𝑙𝑒 𝑃: 𝐾𝑝 = −0,002

                Ao reduzir o valor de 𝑓𝑑 , o
                atraso faz efeito em
                frequências menores,
                tornando o sistema instável
                para a mesma banda passante.

                A aproximação de Padé de 1ª
                ordem representou bem o
                sistema para 𝑓 ≤ 𝑓𝑑 /10.

                O atraso pode ser desprezado
                para 𝑓 ≤ 𝑓𝑑 /100.
```

### Página 09

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=9)

```text
                  Resumo da Análise
Para um sistema de controle com um atraso de 𝑡𝑑 , sabe-se que:
• Se a banda passante desejada (passagem por 0𝑑𝐵) for duas
  décadas inferior à frequência do atraso, ou seja, 𝑏𝑎𝑛𝑑𝑎 ≤
  𝑓𝑑 /100, é possível desprezar o atraso na modelagem e no
  projeto do controle;
• Se a banda passante desejada estiver entre duas décadas e uma
  década abaixo da frequência do atraso, ou seja, fd /100 ≤
  𝑏𝑎𝑛𝑑𝑎 ≤ 𝑓𝑑 /10, é necessário modelar o atraso no projeto do
  controle, podendo ser aproximado por Padé de 1ª ordem;
• Se a banda passante desejada for superior a uma década abaixo
  da frequência do atraso, ou seja, 𝑏𝑎𝑛𝑑𝑎 ≥ 𝑓𝑑 /10, é necessário
  modelar o atraso no projeto do controle e a aproximação de Padé
  de 1ª ordem não é mais válida;
```

### Página 10

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=10)

```text
                 Resumo da Análise
Para um sistema de controle com um atraso de 𝑡𝑑 , sabe-se que
(continuação):
• No caso da 𝑏𝑎𝑛𝑑𝑎 ≥ 𝑓𝑑 /10, sugere-se usar uma aproximação de
  Padé de ordem superior ou aumentar diminuir o atraso (se
  possível) de forma a permitir realizar o controle de forma
  adequada;
• Uma alternativa também, neste caso, é usar ferramentas de
  controle digital em tempo discreto (transformada Z) para realizar
  o controle neste domínio, representando o atraso por amostras e
  usando um Preditor de Smith, por exemplo, para compensar o
  efeito atraso e garantir a banda passante elevada do sistema de
  controle.
```

### Página 11

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=11)

```text
          Princípio do Modelo Interno
Toda a análise apresentada relacionando o tipo do sinal de entrada
com o tipo do sistema em malha aberta (ramo direto) nada mais é
do que uma visão simplificada do Princípio do Modelo Interno
(Internal Model Principle – Francis & Wonham – 1976), que dita que:

    A função de transferência em malha aberta (ramo direto) do
   sistema de controle deve incorporar um modelo duplicado da
estrutura dinâmica do sinal de referência que se deseja seguir e dos
 sinais das perturbações que se desejam atenuar caso o projetista
      esteja interessado em alcançar erros nulos estacionários.

Esse princípio pode ser facilmente deduzido considerando um
sistema de controle em malha fechada com realimentação unitária.
```

### Página 12

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=12)

```text
          Princípio do Modelo Interno
Partindo do erro do sistema no domínio em Laplace, tem-se:

                                      𝑅 𝑠
     𝐸 𝑠 =𝑅 𝑠 −𝑌 𝑠 = 1−𝑇 𝑠 𝑅 𝑠 =
                                 1 + 𝐺𝑐 𝑠 𝐺 𝑠

Sabendo que o sinal de entrada e cada função de transferência pode
ser representado por uma razão de polinômios, tem-se:

                       𝐷𝐺𝑐 𝑠 𝐷𝐺 𝑠       𝑁𝑅 𝑠
          𝐸 𝑠 =
                𝐷𝐺𝑐 𝑠 𝐷𝐺 𝑠 + 𝑁𝐺𝑐 𝑠 𝑁𝐺 𝑠 𝐷𝑅 (𝑠)

                         𝐷𝐺𝑐 𝑠 𝐷𝐺 𝑠 𝑁𝑅 𝑠
                   𝐸 𝑠 =
                             Δ(𝑠)   𝐷𝑅 (𝑠)
```

### Página 13

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=13)

```text
          Princípio do Modelo Interno
Δ(𝑠) é o polinômio característico do sistema em MF. Se o sistema foi
projetado para ser estável, as raízes desse polinômio estão no lado
esquerdo do plano 𝑠 , ou seja, são componentes puramente
transitórias, que não definem o comportamento estacionário do
erro. Neste caso, o comportamento estacionário do erro será
definido por 𝐷𝑅 (𝑠) e sua relação com 𝐷𝐺𝑐 𝑠 𝐷𝐺 𝑠 .
No caso de entrada do tipo 𝑗, 𝐷𝑅 𝑠 = 𝑠 𝑗 , significando que o erro
possuirá um polo de ordem 𝑗 − 1 na origem, que gerará um erro
estacionário infinito. Agora, se 𝐷𝐺𝑐 𝑠 tiver a mesma componente
𝑠 𝑗 da entrada, 𝐷𝑅 (𝑠) será cancelada, sobrando somente polos e
zeros do controlador e do processo, que tenderão a zero em regime
estacionário, fazendo o erro se anular.
```

### Página 14

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=14)

```text
          Princípio do Modelo Interno
De forma similar, se o sinal de referência for senoidal com
frequência 𝜔 , então tem-se que 𝑅 𝑠 = 𝑠/(𝑠 2 + 𝜔2 ) , sendo
𝐷𝑅 𝑠 = 𝑠 2 + 𝜔2 . Neste caso, se 𝐷𝑅 𝑠 não for anulado por
𝐷𝐺𝑐 𝑠 , então o erro terá dois polos imaginários puros sobre o eixo
𝑗𝜔, gerando um erro estacionário oscilatório, ou seja, o sistema não
será capaz de seguir a entrada senoidal, já que o erro permanece
senoidal.
Por outro lado, se 𝐺𝑐 𝑠 tiver uma componente 1/(𝑠 2 + 𝜔2 ) na sua
estrutura, tem-se que 𝐷𝐺𝑐 𝑠 terá 𝑠 2 + 𝜔2 na sua estrutura, que
se cancelará com 𝐷𝑅 𝑠 . Assim, o que sobra na variável 𝐸(𝑠) são os
polos e zeros amortecidos que só gerarão componentes transitórias
no erro, fazendo com que sua resposta estacionária seja nula.
```

### Página 15

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=15)

```text
  Efeito da Saturação (Não-Linearidade)
A saturação ocorre quando um determinado elemento do sistema
de controle não é capaz de produzir uma saída maior ou menor que
determinados valores limites. Esse elemento, em geral, é o atuador,
que possui um limite de potência para atuar no processo. Essa
saturação é responsável por limitar a variável de controle,
imputando um limite na dinâmica da variável de saída (primária) do
sistema de controle, limite este que muitas vezes é erroneamente
desprezado no projeto de controladores.
Considere o exemplo de um motor de c.c., em que se deseja
controlar a velocidade do eixo a partir da sua tensão de armadura.
Sabe-se que a dinâmica da velocidade do motor depende da sua
inércia (polo mecânico) e da indutância do enrolamento de
armadura (polo elétrico).
```

### Página 16

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=16)

```text
  Efeito da Saturação (Não-Linearidade)

Se o controlador for projetado para impor uma dinâmica rápida
demais para a velocidade do eixo (agressivo), é possível que a
variável de saída do controlador, 𝑣(𝑡) , ultrapasse os valores
nominais aceitáveis do motor. Além disso, sabe-se que, na prática, o
os atuadores dos motores (inversores) não são capazes de produzir
valores muito elevados de tensão.
Assim, o sistema entra em saturação, ou seja, sai de sua região
linear de operação e entra numa região em que não importa o
quanto se aumente o valor de 𝑣 𝑡 que sai do controlador, o
atuador e o motor (processo/planta) não irá responder ao comando
do controlador.
```

### Página 17

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=17)

```text
  Efeito da Saturação (Não-Linearidade)

Algumas vezes, a combinação da saturação com controle agressivo
pode gerar instabilidades no sistema de controle. Em outros
momentos, a saturação pode provocar comportamentos
indesejados no controlador, como é o caso do fenômeno chamado
windup.
O windup ocorre toda vez que se utilizam estruturas de controlador
com integradores puros (polo na origem, como é o caso do PI) e o
controle é agressivo o suficiente para provocar saturações toda vez
em que a referência de controle é alterada ou uma perturbação
surge.
```

### Página 18

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=18)

```text
  Efeito da Saturação (Não-Linearidade)
Nesse caso, o atuador permanece saturado por um tempo,
enquanto o erro na entrada do controlador continua não nulo (o
controle ainda está no transitório), fazendo o integrador acumular
energia desnecessariamente, ao tentar atuar no sistema sem saber
que está saturado.
Dependendo do ganho integral, essa energia acumulada é grande a
ponto de fazer a variável de saída passar bastante do valor desejado
(sobressinal não projetado), pois a saída do integrador mantém a
saturação ativa por tempo demasiado.
Só quando o erro se torna negativo, é que a energia do integrador
começa a diminuir até chegar ao valor desejado, gerando um tempo
de acomodação maior do que o projetado, caso o projetista tenha
ignorado o efeito da saturação no projeto.
```

### Página 19

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=19)

![Modelo de simulação do Buck com saturação](figuras/tema-11-p19.webp)

```text
  Efeito da Saturação (Não-Linearidade)
O efeito do windup no integrador do PI pode ser visto no exemplo
abaixo da simulação do sistema de controle de um conversor Buck,
com ganhos 𝐾𝑝 e 𝐾𝑖 elevados.
```

### Página 20

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=20)

```text
  Efeito da Saturação (Não-Linearidade)
Existem algumas formas de mitigar o efeito do windup. A mais
racional é refazer o projeto do controlador de forma que os ganhos
𝐾𝑝 e 𝐾𝑖 não gerem mais saturação no atuador e processo, evitando
a ocorrência do windup no integrador do PI.
Porém, isso gera um aumento considerável no tempo de
acomodação do sistema de controle. Se os requisitos de projeto
impuserem dinâmicas mais rápidas, não se pode evitar a saturação.
Nesse caso, o ideal é implementar uma estratégia de anti-windup. A
estratégia mais simples (há várias) funciona assim: toda vez que a
saída do controlador saturar, aplique entrada nula no integrador do
PI em vez do sinal de erro. Assim, evita-se que o integrador acumule
energia desnecessariamente durante as saturações (a saída do
integrador fica fixa, grampeada). Essa estratégia se chama clamping.
```

### Página 21

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=21)

![Diagrama do clamping](figuras/tema-11-p21.webp)

```text
  Efeito da Saturação (Não-Linearidade)
A estratégia de anti-windup do tipo clamping é mostrada no
diagrama de blocos abaixo. O efeito benéfico da estratégia de anti-
windup pode ser visto na mesma simulação do conversor Buck.
```

### Página 22

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=22)

![Resposta sem e com anti-windup](figuras/tema-11-p22.webp)

```text
  Efeito da Saturação (Não-Linearidade)
Sem anti-windup: sobressinal de 13,25 𝑉 e tempo de acomodação
de 21,67 𝑚𝑠 (1%). Com anti-windup: sobressinal de 1,85 𝑉 e
tempo de acomodação de 13,75 𝑚𝑠 (1%).
```

### Página 23

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=23)

```text
  Efeito da Saturação (Não-Linearidade)
Vale ressaltar que o efeito do windup, não mitigado por uma
estratégia anti-windup adequada, se torna particularmente
excessivo e nocivo a medida que o sistema de controle se torna
mais complexo.
Um caso típico ocorre quando temos um sistema de controle em
cascata cuja malha interna é responsável por controlar uma variável
secundária com pouca energia armazenada e cuja malha externa é
responsável por controlar uma variável primária com muita energia
armazenada. Se controladores com integradores forem usados nas
duas malhas, ocorrerá o efeito windup em cascata, gerando tempos
de acomodação exageradamente grandes e possíveis instabilidades.
Nestes casos, a estratégia anti-windup não é opcional, é obrigatória.
```

### Página 24

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=24)

```text
                Controle em Cascata
A ordem da função de transferência de um processo está
diretamente ligada à quantidade de variáveis de estado que este
possui. As variáveis de estado podem ou não representar
fenômenos físicos distintos que ocorrem no processo.
No caso de conversores estáticos, as variáveis de estado, em geral,
estão ligadas aos elementos armazenadores de energia. Para os
capacitores, a tensão é a variável de estado, por estar ligada à
energia armazenada nele. Para os indutores, a corrente é a variável
de estado, por estar ligada à energia armazenada nele.
Assim, quando o conversor possui um único elemento armazenador
de energia, ele tem uma única EDO que se transforma em função
transferência de 1ª ordem. Assim, o sistema de controle tem uma
única malha, sendo chamado de controle de malha simples.
```

### Página 25

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=25)

```text
                Controle em Cascata
Entretanto, os conversores estáticos mais usuais possuem dois ou
mais elementos armazenadores de energia, sendo representados
por funções de transferência de 2ª ordem ou superior.
Nesses casos, o sistema de controle tem como objetivo central o
controle de uma única variável, chamada de variável primária, p.ex.
a tensão na carga de uma fonte chaveada. Ao projetar um sistema
de controle de malha simples, garantimos que a variável controlada
(primária) terá o comportamento dinâmico e estático desejado.
Por outro lado, as variáveis de estado internas (secundárias), não
envolvidas na tarefa do controle, possuem dinâmicas próprias
desconhecidas e podem apresentar sobressinais e variações bruscas
capazes de danificar permanentemente os dispositivos próximos ao
elemento armazenador de energia em questão.
```

### Página 26

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=26)

![Inversor trifásico e suas variáveis de estado](figuras/tema-11-p26.webp)

```text
                Controle em Cascata
Este tipo de situação pode ocorrer principalmente nos casos em que
a variável primária pertence a um elemento armazenador de
energia cuja energia armazenada é muito superior às energias
armazenadas nos elementos vinculados às variáveis de estado
secundárias. Exemplo prático em um inversor trifásico:
                  𝐶𝑑𝑐 = 1 𝑚𝐹 / 𝑣𝑑𝑐 = 600 𝑉 / 𝐸𝑐 = 180 𝐽

                                     𝐿𝑓 = 1 𝑚𝐻 / 𝑖𝐿𝑓 = 30 𝐴 / 𝐸𝑐 = 0,45 𝐽
```

### Página 27

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=27)

```text
                Controle em Cascata
Se um controle de malha simples for projetado para a tensão no
barramento c.c. e o projeto do controlador for um pouco agressivo,
ao se realizar um degrau na tensão de referência, a energia
necessária para atender à dinâmica do barramento c.c. na
velocidade desejada será tão grande que danificará todos os
indutores e semicondutores por sobrecorrente.
Nesse caso, as variáveis de estado secundárias (correntes nos
indutores e tensão no capacitor do filtro c.a.) não podem ficar sem
controle, ou seja, é necessário projetar um sistema que controle não
só a dinâmica da variável primária, mas também as dinâmicas das
variáveis secundárias do processo. Esse tipo de controle é
conhecido como controle em cascata ou controle aninhado
(cascaded / nested control).
```

### Página 28

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=28)

```text
                 Controle em Cascata
No controle em cascata, as EDOs que representam as dinâmicas das
variáveis de estado de interesse, sejam primária ou secundárias, são
transformadas em funções de transferência (FT) de ordens menores,
de forma que a variável de controle é a entrada da primeira FT, cuja
saída é uma variável secundária, que é entrada da segunda FT, e
assim sucessivamente, até chegar à última FT, cuja saída é a variável
primária do controle. Nota-se que todas as funções de transferência
do processo estão em cascata, dando origem ao nome.
Cada variável secundária de cada FT é medida por um sensor e
realimentada para um controlador cujo papel é controlá-la. Essas
malhas associadas a variáveis secundárias recebem o nome de
malhas de controle internas, secundárias ou escravas.
```

### Página 29

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=29)

![Arquitetura de controle em cascata](figuras/tema-11-p29.webp)

```text
                      Controle em Cascata
A variável secundária mais externa serve de entrada para a última
FT cuja saída é a variável primária, objetivo central do sistema de
controle. Essa última malha recebe o nome de malha de controle
externa, primária ou mestre. O controle em cascata com duas
malhas é bastante típico (diagrama de blocos abaixo), com três é
pouco usual e com quatro malhas não é prático.
                                                                D2
                                                                                    D1
                               Secondary / Slave /
                                  Inner Loop
      y1,sp           y2,sp                                 ＋        y2             ＋    y1
                                                           ＋                    ＋
                Gc1                      Gc2   Gv    Gp2                  Gp1
        ＋                     ＋
         －                     －
                                   ym2
                                               Gm2                         Primary /
                                                                           Master /
              ym1                                                         Outer Loop
                                               Gm1
```

### Página 30

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=30)

```text
                Controle em Cascata
O procedimento adequado de projeto para controles em cascata é
iniciar pela malha de controle mais interna, lembrando de
considerar o atraso do controle e do modulador PWM, caso a banda
de passagem desejada para essa malha seja elevada em
comparação com 𝑓𝑠 . Após finalizar o projeto e testar o controlador
da malha mais interna, se projeta e testa a malha imediatamente
mais externa à primeira e assim sucessivamente. O último projeto
deve ser da malha mais externa, que controla a variável primária.
Em termos de dinâmica de controle, o adequado é a malha mais
interna ser a de dinâmica mais rápida, ou seja, a de maior banda
passante, de forma que não impacte na dinâmica e no
funcionamento das malhas mais externas a ela.
```

### Página 31

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=31)

```text
                 Controle em Cascata
Seguindo essa filosofia, a segunda malha mais interna deverá ter
dinâmica bem mais lenta que a malha mais interna de todas e, ao
mesmo tempo, ser bem mais rápida que a malha imediatamente
mais externa a ela. Por fim, a malha externa, da variável primária, é
a que deverá ter a dinâmica mais lenta de todas, com a menor
banda passante.
Dessa forma, garante-se que, mesmo que as malhas estejam em
cascata, aninhada uma à outra, no projeto do controlador de uma
malha qualquer, é possível desprezar todas as malhas mais internas
a ela, já que estas possuem dinâmica muito mais rápida. Assim,
projetar o sistema de controle em cascata com 𝑁 malhas é
equivalente a projetar 𝑁 controladores em 𝑁 malhas simples (como
se fossem disjuntas), se respeitadas as dinâmicas de cada malha.
```

### Página 32

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=32)

![Circuito e malha simples do Buck](figuras/tema-11-p32.webp)

```text
   Controle em Malha Simples do Buck
Para entender o conceito de malha simples, considere o exemplo de
um conversor Buck no modo de condução contínua e seu controle:
```

### Página 33

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=33)

```text
    Controle em Malha Simples do Buck
O modelo do conversor Buck em pequenos sinais é dado por:

               𝜕𝑖෡𝐿 𝑡
             𝐿           𝑣𝑔 𝑡 + 𝑉𝑔 𝑑መ 𝑡 − 𝑣ො 𝑡
                      = 𝐷ෞ
                  𝜕𝑡

                      𝜕𝑣ො 𝑡           𝑣ො 𝑡
                    𝐶       = 𝑖෡𝐿 𝑡 −
                        𝜕𝑡              𝑅
Obtendo a função de transferência da tensão na carga, tem-se:
                          𝐺𝑣𝑔 (𝑠)                       𝐺𝑣𝑑 (𝑠)
            𝐷                   𝑉𝑔
𝑉 𝑠 =      𝐿𝐶       𝑉𝑔 𝑠 +      𝐿𝐶       𝐷 𝑠
       2   1      1         2   1      1
      𝑠 +     𝑠+           𝑠 +     𝑠+
          𝑅𝐶     𝐿𝐶            𝑅𝐶     𝐿𝐶
```

### Página 34

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=34)

```text
    Controle em Malha Simples do Buck

Na aplicação de interesse, fontes chaveadas, a variável a ser
controlada é a tensão de saída, 𝑉(𝑠), e a variável de controle é a
razão de trabalho do MOSFET, 𝐷(𝑠). A perturbação é a tensão na
fonte primária, 𝑉𝑔 (𝑠). Nos casos em que 𝑉𝑔 (𝑠) não for medida, ela
pode ser desprezada, contanto que o sistema de controle tenha
banda passante suficiente para rejeitar variações em 𝑉𝑔 (𝑠) quando
surgirem.
No exemplo em questão, a energia armazenada no indutor 𝐿 e no
capacitor 𝐶 possuem a mesma ordem de grandeza (unidades de
𝑚𝐽), sendo possível a realização do controle em malha simples.
```

### Página 35

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=35)

```text
    Controle em Malha Simples do Buck
No projeto em questão, decidiu-se por uma banda passante da
ordem de centenas de 𝐻𝑧, inferior a 𝑓𝑑 /100, ou seja, na qual o
atraso poderia ser desprezado.
Como é desejável erro nulo estacionário para referência e
perturbação do tipo degrau, escolheu-se o controlador PI. O zero do
PI foi alocado ao lado direito do plano 𝑠 de forma a aumentar a faixa
de estabilidade do controle. O ganho foi ajustado para um
sobressinal e um tempo de acomodação desejados.
O diagrama de Bode em malha aberta do sistema, mostrando o
projeto do controlador PI e a resposta ao degrau do sistema de
controle se encontram nos próximos slides.
```

### Página 36

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=36)

![Bode em malha aberta do Buck em malha simples](figuras/tema-11-p36.webp)

```text
Controle em Malha Simples do Buck
```

### Página 37

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=37)

![Degrau em malha fechada do Buck em malha simples](figuras/tema-11-p37.webp)

```text
Controle em Malha Simples do Buck
```

### Página 38

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=38)

```text
         Controle em Cascata do Buck
O controle em cascata do Buck só é necessário quando se deseja
controlar a dinâmica da corrente no indutor, que é uma variável
secundária do sistema. A perturbação 𝑣𝑔 (𝑡) é desprezada pelos
mesmos motivos apresentados para o controle simples. Neste caso,
manipula-se as EDOs já transformadas em Laplace, obtendo-se:
                                         Malha interna, tendo 𝑉(𝑠)
                                         como uma perturbação não
          𝑉𝑔                             desprezada (é medida), 𝐷(𝑠)
 𝐼𝐿 (𝑠) =    𝐷(𝑠) − 𝑉 𝑠 /𝑉𝑔              como variável de controle e
          𝑠𝐿                             𝐼𝐿 (𝑠) como variável secundária

               𝑅
     𝑉(𝑠) =         𝐼𝐿 (𝑠)               Malha externa, tendo 𝐼𝐿 (𝑠)
            𝑠𝑅𝐶 + 1                      como variável de controle e
                                         𝑉(𝑠) como variável primária
```

### Página 39

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=39)

```text
          Controle em Cascata do Buck
Na malha de controle interna, 𝑉(𝑠) é uma perturbação medida (é a
variável primária do controle). Devido à isso, é possível usar o valor
medido de 𝑉 𝑠 na malha de controle para provocar o efeito
contrário dessa perturbação, anulando sua ação tanto
transitoriamente quanto em regime permanente.
A lógica é simples. Como a perturbação 𝑉 𝑠 /𝑉𝑔 se subtrai da saída
do controlador 𝐷(𝑠) reduzindo o seu efeito na dinâmica de 𝐼𝐿 (𝑠),
então pode-se somar o termo 𝑉 𝑠 /𝑉𝑔 com 𝐷(𝑠) logo na saída do
controlador, de forma a anular a subtração inerente ao modelo do
conversor. Essa soma de 𝑉 𝑠 /𝑉𝑔 com 𝐷(𝑠) é chamada de controle
antecipatório ou controle por alimentação direta (feedforward).
```

### Página 40

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=40)

```text
         Controle em Cascata do Buck
Com a devida ação feedforward, pode-se considerar que a função
de transferência da malha interna é 𝐼𝐿 𝑠 /𝐷 𝑠 = 𝑉𝑔 /𝑠𝐿 para fins
de projeto do controlador.
No projeto em questão, decidiu-se por uma banda passante da
ordem de unidades de k𝐻𝑧, superior a 𝑓𝑑 /100, já que há duas
malhas e essa é a de dinâmica mais rápida. Assim, os atrasos foram
devidamente modelados usando aproximação de Padé de 1ª ordem.
Como é desejável erro nulo estacionário para a referência, escolheu-
se o controlador PI. O zero do PI foi alocado à esquerda do plano 𝑠,
garantindo uma boa faixa de estabilidade. O ganho foi ajustado para
uma banda de passagem desejada sem muito sobressinal. O
diagrama de Bode e resposta ao degrau estão nos slides seguintes.
```

### Página 41

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=41)

![Bode em malha aberta da malha interna](figuras/tema-11-p41.webp)

```text
Controle em Cascata do Buck
```

### Página 42

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=42)

![Degrau em malha fechada da malha interna](figuras/tema-11-p42.webp)

```text
Controle em Cascata do Buck
```

### Página 43

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=43)

```text
         Controle em Cascata do Buck
A malha de controle externa não possui perturbações, tendo 𝐼𝐿 (𝑠)
como a variável de controle e 𝑉(𝑠) como a variável primária a ser
controlada, com função de transferência de 1ª ordem.
Como mencionado antes, o adequado é projetar o controlador da
malha externa para ter uma dinâmica bem mais lenta que a
dinâmica da malha interna, que possui uma frequência de crossover
de 4,63 𝑘𝐻𝑧. A dúvida é o quanto mais lento é aceitável em um
projeto como esses. Para sanar essa dúvida, é apresentado
diagrama de Bode do processo externo V(𝑠)/𝐼𝐿 𝑠 considerando e
desprezando o sistema de controle da malha interna, de forma a
descobrir qual o limite aceitável para a banda passante da malha
externa de forma a considerar ambas as malhas disjuntas.
```

### Página 44

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=44)

![Bode do processo externo com e sem influência da malha interna](figuras/tema-11-p44.webp)

```text
Controle em Cascata do Buck
```

### Página 45

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=45)

```text
          Controle em Cascata do Buck
Note que, se for respeitada a condição da banda passante da malha
externa ser, pelo menos, 10 vezes menor que a da malha interna,
𝑓𝑒𝑥𝑡𝑒𝑟𝑛𝑎 ≤ 𝑓𝑖𝑛𝑡𝑒𝑟𝑛𝑎 /10, pode-se desprezar o efeito do sistema de
controle da malha interna no projeto do controlador da malha
externa.
No projeto em questão, decidiu-se por uma banda passante bem
próxima de 𝑓𝑖𝑛𝑡𝑒𝑟𝑛𝑎 /10 = 463 𝐻𝑧 , de forma a ter a resposta
dinâmica mais rápida possível com controle em cascata.
Como é desejável erro nulo estacionário para a referência, escolheu-
se o controlador PI. O zero do PI foi alocado para cancelar o polo do
processo. O ganho foi ajustado para a banda de passagem desejada.
O diagrama de Bode e resposta ao degrau estão nos slides
seguintes, juntamente com as respostas reais comparativas.
```

### Página 46

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=46)

![Bode em malha aberta da malha externa](figuras/tema-11-p46.webp)

```text
Controle em Cascata do Buck
```

### Página 47

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=47)

![Degrau em malha fechada da malha externa](figuras/tema-11-p47.webp)

```text
Controle em Cascata do Buck
```

### Página 48

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=48)

![Tensão de saída em malha simples e em cascata](figuras/tema-11-p48.webp)

```text
Controle em Cascata do Buck
```

### Página 49

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=49)

![Corrente no indutor em malha simples e em cascata](figuras/tema-11-p49.webp)

```text
Controle em Cascata do Buck
```

### Página 50

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=50)

```text
                 Resumo da Análise
Considerando os dois sistemas de controle para o conversor Buck,
sendo um de malha simples e o outro em cascata (com duas
malhas), pode concluir que:
✓ Controle de malha simples: mais rápido e direto de se projetar e
  possui um custo menor, pois só utiliza um sensor;
X Controle de malha simples: não é capaz de controlar a dinâmica
  da corrente no indutor (variável secundária), importante se
  houver desbalanço energético natural entre as variáveis de
  estado do conversor; não consegue uma resposta amortecida e
  rápida simultaneamente para a tensão de saída (variável
  primária); oscila consideravelmente na presença de perturbação;
```

### Página 51

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=51)

```text
                 Resumo da Análise
Considerando os dois sistemas de controle para o conversor Buck,
sendo um de malha simples e o outro em cascata (com duas
malhas), pode concluir que (continuação):
✓ Controle em cascata: é capaz de impor dinâmicas controladas
  para ambas as variáveis, alcançando uma banda passante
  superior e uma resposta rápida e amortecida; consegue rejeitar
  bem a perturbação, quase não oscilando;
X Controle em cascata: projeto mais complexo e trabalhoso (duas
  malhas em vez de uma); possui um custo maior (dois sensores
  em vez de um); possui menor confiabilidade, pois monitora mais
  variáveis.

           𝐑𝐞𝐠𝐫𝐚 𝐝𝐞 𝐎𝐮𝐫𝐨 → 𝑓𝑒𝑥𝑡𝑒𝑟𝑛𝑎 ≤ 𝑓𝑖𝑛𝑡𝑒𝑟𝑛𝑎 /10
```

### Página 52

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=52)

```text
       Ferramentas Gráficas de Projeto
O MATLAB possui ferramentas muito úteis, baseadas na teoria
clássica, para o projeto de controladores. Algumas estão disponíveis
desde versões antigas do MATLAB, enquanto outras só são
acessíveis em versões mais recentes.
Os comandos mais utilizados para projeto do LGR são o rlocus e
rlocfind. O primeiro plota o LGR e o segundo permite que se
obtenha o valor do ganho 𝐾 do controlador para uma posição
específica do LGR.
Existem outros comandos que auxiliam no projeto baseado no LGR,
mas não vale a pena explicá-los um. Cabe ao aluno investigar e
descobrir como funcionam.
```

### Página 53

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=53)

```text
       Ferramentas Gráficas de Projeto

Além dos comandos, o MATLAB possui ferramentas gráficas muito
úteis para o projeto de controladores. A seguir serão apresentadas
somente as ferramentas mais conhecidas.
O LTI Viewer / Linear System Analyzer é uma ferramenta gráfica
que auxilia na análise de sistemas lineares e invariantes no tempo. É
possível acessá-la pelo menu ou pelos comandos ltiview /
linearSystemAnalyzer. Com essa ferramenta, é possível obter o LGR,
o diagrama de Bode, o diagrama de Nyquist, a carta de Nichols e
respostas ao degrau e impulso de sistemas modelados em funções
de transferência, no espaço de estados ou como polo-zero-ganho.
```

### Página 54

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=54)

![Linear System Analyzer com resposta temporal](figuras/tema-11-p54.webp)

```text
      Ferramentas Gráficas de Projeto
Usando o botão direito do mouse, é possível acessar informações
detalhadas de cada tipo de resposta.
```

### Página 55

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=55)

![Linear System Analyzer com mapa de polos e zeros](figuras/tema-11-p55.webp)

```text
      Ferramentas Gráficas de Projeto
Usando o botão direito do mouse, é possível acessar informações
detalhadas de cada tipo de resposta.
```

### Página 56

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=56)

![Análises simultâneas no Linear System Analyzer](figuras/tema-11-p56.webp)

```text
       Ferramentas Gráficas de Projeto
Inclusive, é possível realizar múltiplas análises do mesmo sistema.
```

### Página 57

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=57)

```text
       Ferramentas Gráficas de Projeto
Sem dúvida, a ferramenta gráfica mais importante do MATLAB é o
SISO Design Tool / Control System Designer. É possível acessá-la
pelo menu ou pelos comandos sisotool / controlSystemDesigner.
Essa ferramenta auxilia no projeto de controladores para plantas
SISO lineares e invariantes no tempo.
Com essa ferramenta, é possível manipular os ganhos do
controlador, em tempo real, e observar o LGR, o diagrama de Bode,
a carta de Nichols e a resposta temporal do sistema, até que o
controlador atinja aos requisitos de projeto.
É possível também durante a manipulação, alterar a estrutura do
controlador, adicionando zeros e polos para melhorar alguma
característica desejada do sistema.
```

### Página 58

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=58)

![Seleção da arquitetura e das funções de transferência](figuras/tema-11-p58.webp)

```text
      Ferramentas Gráficas de Projeto
O projetista define a arquitetura e carrega as funções de
transferência do controlador, planta e sensor.
```

### Página 59

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=59)

![Seleção de gráficos no Control System Designer](figuras/tema-11-p59.webp)

```text
       Ferramentas Gráficas de Projeto
Posteriormente, define que gráficos deseja visualizar no processo de
manipulação do controlador (LGR, Bode e temporal).
```

### Página 60

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=60)

![Ajuste interativo do controlador](figuras/tema-11-p60.webp)

```text
       Ferramentas Gráficas de Projeto
O projetista, então, manipula os polos, os zeros e o ganho do
controlador, em tempo real, até encontrar uma resposta que atenda
as especificações de projeto.
```

### Página 61

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=61)

![Ganhos exibidos após o ajuste](figuras/tema-11-p61.webp)

```text
       Ferramentas Gráficas de Projeto
Por fim, os ganhos do controlador projetado ficam disponíveis ao
projetista. É possível salvar o projeto para realizar futuras edições.
```

### Página 62

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=62)

```text
       Ferramentas Gráficas de Projeto

Exercício 3: Projete, utilizando o Control System Designer, o
controlador mais simples para uma planta sem zeros, com um polo
em -100 e ganho estático igual a 1/100.
Requisitos de projeto:
• Erro nulo estacionário para uma entrada tipo degrau;
• Máximo sobressinal menor que 3%;
• Tempo de acomodação (2%) menor que 20ms.
```

### Página 63

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=63)

```text
       Ferramentas Gráficas de Projeto
O controlador mais simples que garante erro nulo estacionário para
entrada tipo degrau é o PI (já a planta é tipo 0). A ferramenta é
inicializada com a planta e o controlador pré-definidos. É pedido
para mostrar o LGR e a resposta temporal ao degrau unitário.
No gráfico temporal, pediu-se para observar o máximo sobressinal e
o tempo de acomodação (2%). Primeiramente, tentou-se alocar o
zero do PI entre os dois polos (entre -100 e 0). Entretanto, o tempo
de acomodação ficava acima dos 100ms. Em seguida, alocou-se o
zero após o polo em -100 e foi feito um ajuste fino da posição do
zero e do ganho até que o máximo sobressinal ficasse abaixo dos 3%
e o tempo de acomodação abaixo dos 20ms.
```

### Página 64

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=64)

![LGR e degrau no exercício 3](figuras/tema-11-p64.webp)

```text
       Ferramentas Gráficas de Projeto
A solução gráfica no LGR e na resposta temporal é vista abaixo.
```

### Página 65

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=65)

![Ganhos do PI no exercício 3](figuras/tema-11-p65.webp)

```text
       Ferramentas Gráficas de Projeto
Os ganhos finais do controlador PI são mostrados abaixo.
```

### Página 66

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=66)

```text
       Ferramentas Gráficas de Projeto

Além de permitir o ajuste manual do controlador, a ferramenta
possui algoritmos que realizam a sintonia automática de
controladores (encontram o tipo e os ganhos do controlador
baseado em uma característica desejada pelo projetista), como:
• Ajuste de PID clássico e robusto;
• Método do modelo interno (IMC);
• Método Linear Quadrático Gaussiano (LQG);
• Método de ajuste da forma de onda ou da banda passante.
```

### Página 67

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=67)

![Métodos de ajuste automático](figuras/tema-11-p67.webp)

```text
       Ferramentas Gráficas de Projeto
Os métodos de ajuste automático são mostrados abaixo.
```

### Página 68

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=68)

```text
       Ferramentas Gráficas de Projeto
Além dos algoritmos de ajuste automático, a ferramenta possui um
algoritmo de otimização de controladores, no qual o projetista
define o tipo do controlador, os ganhos que podem ser buscados no
processo de otimização (incluindo limites mínimos e máximos),
além dos requisitos de projeto (geralmente temporais, como tempo
de pico, máximo sobressinal, tempo de acomodação, etc.).
Após definir o problema, a ferramenta inicia o processo de iterativo
de otimização e finaliza nas seguintes condições:
• Encontrou uma solução viável para os ganhos;
• Chegou ao número limite de iterações sem uma solução viável;
• Chegou a um mínimo local (ficou preso) sem uma solução viável.
```

### Página 69

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=69)

![Passos da otimização](figuras/tema-11-p69.webp)

```text
      Ferramentas Gráficas de Projeto
O passo-a-passo do método de otimização é mostrado abaixo.
```

### Página 70

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=70)

```text
       Ferramentas Gráficas de Projeto

Exercício 4: Projete, utilizando a ferramenta de otimização do
Control System Designer, o controlador mais simples para uma
planta sem zeros, com um polo em -100 e ganho estático igual a
1/100.
Requisitos de projeto:
• Erro nulo estacionário para uma entrada tipo degrau;
• Máximo sobressinal menor que 3%;
• Tempo de acomodação (2%) menor que 20ms.
```

### Página 71

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=71)

```text
       Ferramentas Gráficas de Projeto
O controlador mais simples que garante erro nulo estacionário para
entrada tipo degrau é o PI (já a planta é tipo 0). A ferramenta é
inicializada com a planta e o controlador pré-definidos. É pedido
para mostrar o LGR e a resposta temporal ao degrau unitário.
Na aba de otimização, é iniciado a ferramenta. Os parâmetros a
serem buscados são o ganho e o zero do PI. Define-se que o ganho
pode variar de 0 a 30.000, com valor inicial de 25.000. O zero pode
varia de -150 a 0, com valor inicial de -75.
Como requisitos de projeto foi definido um tempo de subido de até
15ms, tempo de acomodação (2%) de até 20ms e máximo
sobressinal de 3%.
```

### Página 72

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=72)

![Resultado da otimização no exercício 4](figuras/tema-11-p72.webp)

```text
      Ferramentas Gráficas de Projeto
O processo de otimização achou uma solução em uma iteração.
Nota-se, à direita, a região restrita do processo de otimização.
```

### Página 73

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=73)

![LGR e ganhos do exercício 4](figuras/tema-11-p73.webp)

```text
       Ferramentas Gráficas de Projeto
O LGR e os ganhos finais do controlador são mostrados abaixo.
```

### Página 74

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=74)

```text
       Ferramentas Gráficas de Projeto
Há outras ferramentas mais atuais no MATLAB, úteis na modelagem
de sistemas dinâmicos e projeto de controladores:
• Control System Tuner: permite fazer o ajuste de controlador para
  atender requisitos temporais, na frequência, no diagrama de
  Bode e com relação à rejeição de distúrbios. Essa ferramenta
  possui interação com o Simulink e permite o projeto de vários
  sistemas SISO em paralelo ou até de sistemas MIMO;
• PID Tuner: uma ferramenta básica de projeto de controladores
  PID de sistemas SISO. Sua vantagem está na simplicidade das
  ferramentas de ajuste, adequadas para projetistas sem muita
  experiência;
```

### Página 75

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=75)

![Interface do Control System Tuner](figuras/tema-11-p75.webp)

```text
Ferramentas Gráficas de Projeto
     Interface do Control System Tuner
```

### Página 76

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=76)

![Interface do PID Tuner](figuras/tema-11-p76.webp)

```text
Ferramentas Gráficas de Projeto
         Interface do PID Tuner
```

### Página 77

[Ver página no PDF](../Tema_11_Aspectos_Praticos_Sistemas_Controle.pdf#page=77)

```text
       Ferramentas Gráficas de Projeto
Por fim, o MATLAB possui ferramentas gráficas auxiliares:
• Fuzzy Logic Designer: serve para projeto e análise de sistemas de
  controle nebulosos;
• Neuro-Fuzzy Designer: serve para projeto e análise de sistemas
  de controle inteligentes, híbridos de redes neurais artificiais
  (RNA) com sistemas nebulosos (fuzzy);
• MPC Designer: serve para projeto de sistemas de controle
  preditivos (MPC), que é um tipo controle não-linear bastante
  flexível;
• System Identification: utiliza algoritmos de ajuste para gerar um
  modelo dinâmico preciso de uma planta desconhecida a partir de
  medições em suas entradas e saídas.
```
