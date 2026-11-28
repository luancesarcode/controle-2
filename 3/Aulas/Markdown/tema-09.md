# Tema 9 · Propriedades do Lugar Geométrico das Raízes

[PDF original (41 páginas)](../Tema_9_Propriedades_LGR.pdf) · [Índice de aulas](README.md)

## LGR generalizado

Nas [pp. 3–10](#página-03), a aula troca o ganho usual por um parâmetro real $a$ que entra de forma afim na equação característica $D_0(s)+aD_1(s)=0$. O LGR associado à variação de $a\ge0$ é o de $1+aD_1(s)/D_0(s)=0$. Use os polos e zeros de $D_1/D_0$ no esboço. Essa razão reproduz os polos de malha fechada do modelo original para cada $a$. Ao simplificar $D_1/D_0$, registre à parte qualquer raiz fixa comum aos dois polinômios.

O exemplo das pp. 3–10 usa $G(s)=10/[(s+2)(s+p_1)]$ com realimentação unitária. O denominador de malha fechada é $s^2+2s+10+p_1(s+2)$. Portanto, a razão equivalente é $(s+2)/(s^2+2s+10)$, com polos em $-1\pm j3$ e zero em $-2$. Os ramos se encontram em $s=-2-\sqrt{10}\approx-5{,}162$, com $p_1=2+2\sqrt{10}\approx8{,}325$.

- [Exercício 1, pp. 11–14](#página-11). $G=100/[s(s+p_1)]$ gera a razão $s/(s^2+100)$. O polo duplo de malha fechada está em $-10$ para $p_1=20$.
- [Exercício 2, pp. 15–18](#página-15). Para $G=1/[s(s+a)]$ com ganho $K>0$, a razão do LGR em $a$ é $s/(s^2+K)$. Seus polos iniciais são $\pm j\sqrt K$, e o encontro no eixo real ocorre em $-\sqrt K$ quando $a=2\sqrt K$.

## Efeito do sinal nas regras do LGR

Para a realimentação negativa, escreva $1+KL_0=0$ e separe o sinal de $K$ e de qualquer fator real negativo contido em $L_0$. Nas [pp. 19–31](#página-19), a convenção é comparar $kF=-1$ com $kF=+1$, sempre com $k>0$ e o sinal constante escolhido explicitamente.

| Equação | Ângulo de $F(s)$ | Elementos reais à direita do ponto | Ângulos das assíntotas |
| --- | --- | --- | --- |
| $kF=-1$ | $(2q+1)180^\circ$ | Ímpar | $(2q+1)180^\circ/(n-m)$ |
| $kF=+1$ | $360^\circ q$ | Par | $360^\circ q/(n-m)$ |

$q$ é inteiro, $n$ conta polos e $m$ conta zeros finitos com multiplicidade. Para $n>m$, o centro das assíntotas é $(\sum p_i-\sum z_i)/(n-m)$. Em ambas as convenções, use $k=1/|F(s)|$, os candidatos reais de $dk/ds=0$ e a equação característica para confirmar cruzamentos do eixo imaginário. Ao calcular ângulos de chegada, de partida ou em um polo-alvo, use $\arg(s-p)$ e $\arg(s-z)$ com o quadrante correto.

Nos [exercícios 3 e 4, pp. 32–41](#página-32), pratique os segmentos reais para ambos os sinais. O exercício 3 usa $(s+3)/[s(s+1)(s+2)(s+4)]$ e o exercício 4 usa $(s-20)/[(s+10)(s-5)]$. No exercício 4, a faixa de estabilidade assintótica é $-5<K<-2{,}5$, obtida também dos coeficientes de $s^2+(5+K)s-50-20K$.

## Texto dos slides por página

A extração mantém a ordem dos slides. Use as notas acima para recuperar a notação e abra a página indicada para conferir detalhes gráficos e equações.

### Página 01

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=1)

```text
      Universidade Federal de Pernambuco – UFPE
          Centro de Tecnologia e Geociências – CTG
           Departamento de Engenharia Elétrica – DEE

Engenharia de Controle 2
Tema 9 – Propriedades do Lugar Geométrico das
                   Raízes

                   Fabrício Bradaschia
```

### Página 02

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=2)

```text
                  Objetivos do Tema

Os objetivos deste tema são:
• Mostrar o conceito de LGR generalizado: esboçar e refinar o LGR
  para variações de parâmetros diferentes do ganho 𝐾, como é o
  caso de estudo de sensibilidade a variações paramétricas da
  planta ou do sensor;
• Mostrar o LGR para valores negativos de 𝐾 e também para
  sistemas que possuam realimentação positiva: as regras de
  esboço e refinamento são adaptadas para estes casos.
```

### Página 03

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=3)

![Diagrama do sistema com parâmetro de planta variável](figuras/tema-09-p03.webp)

```text
                  LGR Generalizado
Até o momento o LGR foi esboçado e refinado em função do ganho
em malha aberta, 𝐾. Frequentemente, é necessário analisar o
posicionamento dos polos em MF quando um outro parâmetro do
sistema varia, como, por exemplo, um parâmetro da planta.
Considere o exemplo abaixo, no qual o ganho do controlador já está
projetado e deseja-se estudar a sensibilidade dos polos em MF para
um parâmetro interno 𝑝1 . Como obter o LGR em função de 𝑝1 , já
que as regras foram todas deduzidas para um ganho 𝐾
multiplicando 𝐺 𝑠 𝐻 𝑠 ?
```

### Página 04

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=4)

```text
                   LGR Generalizado
Para o caso do ganho 𝐾, o denominador da função de transferência
em malha fechada, 𝑇 𝑠 , é igual a 1 + 𝐾𝐺 𝑠 𝐻 𝑠 . Assim, o
objetivo é encontrar os pontos do plano 𝑠 que fazem 𝐾𝐺 𝑠 𝐻 𝑠 =
− 1 para todos os valores de 𝐾 ∈ 0, +∞ .
Assim, para o caso do polo em −𝑝1 , a filosofia deve ser semelhante:
• Encontrar a função em malha fechada, 𝑇 𝑠 ;
• Manipular 𝑇 𝑠 de forma que o seu denominador possa ser
  escrito na forma 1 + 𝑝1 𝐺 ′ 𝑠 𝐻 ′ 𝑠 ;
• Como a manipulação foi feita usando a mesma função 𝑇 𝑠 , os
  pontos do plano 𝑠 que fazem 𝑝1 𝐺 ′ 𝑠 𝐻 ′ 𝑠 = −1 para todos os
  valores de 𝑝1 ∈ 0, +∞ são pontos do LGR de 𝑇 𝑠 , da mesma
  forma que seria para o parâmetro 𝐾.
```

### Página 05

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=5)

```text
                  LGR Generalizado
É evidente que as regras estudadas até então podem ser usadas
para esboçar e refinar o LGR de 𝑝1 𝐺 ′ 𝑠 𝐻 ′ 𝑠 = −1.
Para o exemplo apresentado anteriormente, tem-se que a função de
transferência em malha fechada é:

           10                           10
𝐺 𝑠 =              e𝐻 𝑠 =1⇒𝑇 𝑠 =
      𝑠 + 2 𝑠 + 𝑝1               𝑠 + 2 𝑠 + 𝑝1 + 10

Manipulando 𝑇 𝑠 , é possível isolar o termo desconhecido 𝑝1 no
denominador. Assim:

                10                      10
 𝑇 𝑠 = 2                     = 2
      𝑠 + 𝑝1 + 2 𝑠 + 10 + 2𝑝1 𝑠 + 2𝑠 + 10 + 𝑝1 𝑠 + 2
```

### Página 06

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=6)

```text
                 LGR Generalizado
Dividindo o numerador e o denominador de 𝑇 𝑠 pela parte do
denominador que independe de 𝑝1 , encontra-se um novo
denominador no formato 1 + 𝑝1 𝐺 ′ 𝑠 𝐻 ′ 𝑠 . Assim:

                                        ′
                                              10
               10                 𝑝1 𝐺 𝑠 = 2
           2 + 2𝑠 + 10                    𝑠 + 2𝑠 + 10
𝑇 𝑠 =    𝑠               ⇒
                 𝑠+2
      1 + 𝑝1 2                                            𝑠+2
             𝑠 + 2𝑠 + 10   𝑝1 𝐺 ′ 𝑠 𝐻 ′ 𝑠 = 𝑝1
                                                     𝑠 2 + 2𝑠 + 10
É possível encontrar as funções 𝐺 ′ 𝑠       e 𝐻′ 𝑠     do sistema
equivalente:

                        10                  𝑠+2
         𝐺′ 𝑠   =     2
                                    ′
                                 e 𝐻 𝑠 = 𝑝1
                  𝑝1 𝑠 + 2𝑠 + 10             10
```

### Página 07

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=7)

```text
                  LGR Generalizado
Assim, os sistemas abaixo são equivalentes, pois possuem a mesma
função de transferência de malha fechada, 𝑇 𝑠 :

                                          𝐾 ′ = 𝑝1
              𝐾=1

                 10         ′
                                         10
      𝐺 𝑠 =                𝐺 𝑠 =      2 + 2𝑠 + 10
            𝑠 + 2 𝑠 + 𝑝1 ≡       𝑝1 𝑠

                                                  𝑠+2
             𝐻(𝑠) = 1                 𝐻′ 𝑠   = 𝑝1
                                                   10
Devido à equivalência entre os sistemas, ao fazer 𝑝1 ∈ 0, +∞ , o
LGR de um será idêntico ao LGR do outro. Só que, enquanto o da
esquerda não está no formato adequado para esboçar e refinar o
LGR, o da direita está. Este é o conceito do LGR generalizado.
```

### Página 08

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=8)

```text
                  LGR Generalizado
É importante ressaltar que ambos os sistemas possuem a mesma
função de transferência de malha fechada, 𝑇 𝑠 , embora suas
funções de transferência de malha aberta sejam distintas. Mesmo
com LGRs distintos para ambos os casos (𝐾 e 𝑝1 ), os ramos obtidos
representam os caminhos dos mesmos polos em MF, pois 𝑇 𝑠 é o
mesmo.
Além disso, as regras que definem o esboço e o refinamento do LGR
(por exemplo, um ramo se inicia em um polo de malha aberta e
terminam em um zero de malha aberta) só têm sentido se o sistema
tiver o denominador no formato 1 + 𝐾𝐺 𝑠 𝐻 𝑠 .
Portanto, no LGR generalizado, os ramos se iniciam e terminam nos
polos e zeros em malha aberta do sistema equivalente, mas não nos
polos e zeros em malha aberta do sistema original.
```

### Página 09

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=9)

```text
                  LGR Generalizado
Ao aplicar as regras de esboço e refinamento no sistema
𝑝1 𝐺 ′ 𝑠 𝐻 ′ 𝑠 , obtém-se o zero em −2 e polos em −1 ± 𝑗3. O
segmento válido no eixo real é −∞, −2 . O LGR só possui uma
assíntota partindo de 𝜎𝑎 = 0 e com ângulo 𝜃𝑎 = 180°.
O LGR só possui um ponto de entrada definido por 𝜕𝑝1 \𝜕𝜎 = 𝜎 2 +
4𝜎 − 6 = 0, no intervalo de −∞, −2 . Esse ponto é igual a 𝜎 =
− 5,16 e possui ganho 𝑝1 = 8,32.
Os ângulos de partida dos polos complexos são encontrados usando
                                               −1 3
a regra dos ângulos, no qual    −𝜃1 − 90° + 𝑡𝑔        = −180° .
                                                  1
Assim, 𝜃−1±𝑗3 = ±161,57°.
```

### Página 10

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=10)

![LGR em função de p₁](figuras/tema-09-p10.webp)

```text
                   LGR Generalizado
O LGR generalizado do sistema em função de 𝑝1 é visto abaixo:
```

### Página 11

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=11)

```text
                  LGR Generalizado

Exercício 1: Considerando o sistema com realimentação unitária e
com função de transferência de ramo direto dada abaixo, esboce e
refine o LGR em função do polo −𝑝1 ∈ 0, +∞ .

                                100
                       𝐺 𝑠 =
                             𝑠 𝑠 + 𝑝1
```

### Página 12

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=12)

```text
                  LGR Generalizado
Para o exemplo apresentado, tem-se que a função de transferência
em malha fechada é:

                       100          100
           𝑇 𝑠 =               = 2
                 𝑠 𝑠 + 𝑝1 + 100 𝑠 + 𝑝1 𝑠 + 100

Reescrevendo o denominador de 𝑇 𝑠 para que tenha o formato
1 + 𝑝1 𝐺 ′ 𝑠 𝐻 ′ 𝑠 , tem-se:

                                      100
                    100           𝑠 2 + 100
           𝑇 𝑠 = 2            =             𝑠
                𝑠 + 100 + 𝑝1 𝑠 1 + 𝑝1
                                       𝑠 2 + 100

                   ′    ′
                                 𝑠
               𝑝1 𝐺 𝑠 𝐻 𝑠 = 𝑝1 2      = −1
                              𝑠 + 100
```

### Página 13

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=13)

```text
                   LGR Generalizado
Neste caso, o sistema equivalente em malha aberta tem dois polos
imaginários conjugados em ±𝑗10, um zero em zero e um zero no
infinito. O segmento válido no eixo real é −∞, 0 . A única assíntota
tem 𝜎𝑎 = 0 e 𝜃𝑎 = 180°. Assim, os dois ramos saem dos polos com
um determinado ângulo de partida, entram no eixo real em algum
ponto no intervalo −∞, 0 e se dirigem aos zeros em zero e em
− ∞.
O ponto de chegada ao eixo real é encontrado como 𝜎 = −10, que
ocorre quando 𝑝1 = 20. O ângulo de partida dos polos imaginários
é 𝜃±𝑗10 = ±180∘ . Os cruzamentos com o eixo real são iguais aos
polos em malha aberta ±𝑗10.
```

### Página 14

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=14)

![LGR do exercício 1](figuras/tema-09-p14.webp)

```text
                   LGR Generalizado
Assim, o LGR para uma variação positiva de 𝑝1 é:
```

### Página 15

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=15)

![Diagrama do exercício 2](figuras/tema-09-p15.webp)

```text
                  LGR Generalizado

Exercício 2: Considere o sistema abaixo com dois parâmetros
desconhecidos. Esboce e refine o LGR em função de 𝑎 ∈ 0, +∞ . A
resposta ficará em função de 𝐾.
```

### Página 16

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=16)

```text
                  LGR Generalizado
Para o exemplo apresentado, tem-se que a função de transferência
em malha fechada é:

                       𝐾          𝐾
             𝑇 𝑠 =          = 2
                   𝑠 𝑠+𝑎 +𝐾   𝑠 + 𝐾 + 𝑎𝑠

Reescrevendo o denominador de 𝑇 𝑠 para que tenha o formato
1 + 𝑎𝐺 ′ 𝑠 𝐻 ′ 𝑠 , tem-se:

                                 𝐾
                              𝑠 2+𝐾
                       𝑇 𝑠 =       𝑎𝑠
                             1+ 2
                                 𝑠 +𝐾
                                     𝑠
                 𝑎𝐺 ′ 𝑠 𝐻 ′ 𝑠   =𝑎 2   = −1
                                  𝑠 +𝐾
```

### Página 17

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=17)

```text
                   LGR Generalizado
Neste caso, o sistema equivalente em malha aberta tem dois polos
imaginários conjugados em ±𝑗 𝐾, um zero em zero e um zero no
infinito. O segmento válido no eixo real é −∞, 0 . A única assíntota
tem 𝜎𝑎 = 0 e 𝜃𝑎 = 180°. Assim, os dois ramos saem dos polos com
um determinado ângulo de partida, entram no eixo real em algum
ponto no intervalo −∞, 0 e se dirigem aos zeros em zero e em
− ∞.
O ponto de chegada ao eixo real é encontrado como 𝜎 = − 𝐾, que
ocorre quando 𝑎 = 2 𝐾. O ângulo de partida dos polos imaginários
é 𝜃±𝑗10 = ±180∘ . Os cruzamentos com o eixo real são iguais aos
polos em malha aberta ±𝑗 𝐾.
```

### Página 18

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=18)

![LGR em função de a e K](figuras/tema-09-p18.webp)

```text
                   LGR Generalizado
Assim, o LGR para uma variação positiva de 𝑎, em função de 𝐾, é:
```

### Página 19

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=19)

```text
       LGR com Realimentação Positiva
Até o momento, todas as regras de esboço, refinamento, LGR
generalizado e contorno das raízes foram deduzidas para sistemas
com realimentação negativa e valores positivos da variação dos
parâmetros (𝐾 ∈ 0, +∞ ).
Infelizmente, as regras do LGR mudam consideravelmente se o
sistema tiver realimentação positiva ou se for desejável esboçar o
LGR para valores negativos de um parâmetro 𝐾 desconhecido.
Uma simples mudança do sinal no denominador da função de
transferência de malha fechada do sistema é capaz de tornar o LGR
completamente diferente do original. A seguir são mostradas estas
diferenças.
```

### Página 20

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=20)

![Diagrama com realimentação positiva](figuras/tema-09-p20.webp)

```text
      LGR com Realimentação Positiva
Considere uma planta com um controlador proporcional formando
um sistema em malha fechada com realimentação positiva:

       +

                                            –
```

### Página 21

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=21)

```text
       LGR com Realimentação Positiva
Neste caso, um ponto 𝑠 ′ do plano 𝑠 faz parte do LGR se ele for um
polo de 𝑇 𝑠 para um valor específico de 𝐾 ≥ 0, ou seja, se:

                                 𝐾𝐺(𝑠 ′ )
                    𝑇 𝑠′   =
                             1 − 𝐾𝐺 𝑠 ′ 𝐻(𝑠 ′ )

         𝐾𝐺 𝑠′ 𝐻 𝑠′ = +1 = 1∠𝑛360∘ ,              ∀𝑛 inteiro

Alternativamente, o ponto 𝑠′ é um polo de 𝑇 𝑠             se as duas
condições abaixo forem respeitadas:

                    •   𝐾𝐺(𝑠′)𝐻(𝑠′) = 1

                    •   ∠𝐺 𝑠 ′ 𝐻 𝑠 ′ = 𝑛360∘
```

### Página 22

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=22)

```text
       LGR com Realimentação Positiva
Um outro caso que gera as mesmas duas condições do LGR com
realimentação positiva é quanto há um sistema com realimentação
negativa, mas se deseja obter o LGR para valores negativos de 𝑲,
ou seja, 𝐾 ∈ −∞, 0 .
Neste caso:

                        𝐾𝐺(𝑠)
              𝑇 𝑠 =               ,        ∀𝐾 ≤ 0
                    1 + 𝐾𝐺 𝑠 𝐻(𝑠)

Ao criar a variável auxiliar 𝐾 ′ = −𝐾, obtém-se o seguinte sistema
equivalente:

                       −𝐾 ′ 𝐺(𝑠)
              𝑇 𝑠 =      ′
                                   ,       ∀𝐾 ′ ≥ 0
                    1 − 𝐾 𝐺 𝑠 𝐻(𝑠)
```

### Página 23

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=23)

```text
       LGR com Realimentação Positiva
Neste sistema equivalente, o ponto 𝑠 ′ faz parte do LGR se:

         𝐾 ′ 𝐺 𝑠 ′ 𝐻 𝑠 ′ = +1 = 1∠𝑛360∘ ,       ∀𝑛 inteiro

         •   𝐾 ′ 𝐺(𝑠 ′ )𝐻(𝑠 ′ ) = 1

         •   ∠𝐺 𝑠 ′ 𝐻 𝑠 ′ = 𝑛360∘

Note que as condições de módulo e ângulo acima são equivalentes
as do sistema com realimentação positiva (𝐾 ′ ≠ 𝐾, mas ambos
estão dentro dos módulos). Logo, esboçar o LGR de sistemas com
realimentação positiva e 𝐾 ≥ 0 é equivalente a esboçar o LGR de
sistemas com realimentação negativa e 𝐾 ≤ 0.
```

### Página 24

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=24)

```text
       LGR com Realimentação Positiva
Para ambos os casos apresentados, as condições se resumem a:

            𝐾𝐺 𝑠 ′ 𝐻 𝑠 ′ = +1 = 1∠𝑛360∘ ,    ∀𝑛 inteiro

        •      𝐾𝐺(𝑠 ′ )𝐻(𝑠 ′ ) = 1

        •     ∠𝐺 𝑠 ′ 𝐻 𝑠 ′ = 𝑛360∘

Nota-se que a condição do módulo não é diferente da do sistema
com realimentação negativa e 𝐾 ≥ 0. Por outro lado, a condição do
ângulo mudou, pois, agora, o ângulo deve ser um múltiplo de 360∘
para o ponto 𝑠 ′ pertencer ao LGR.
Como esta diferença altera as regras de esboço, refinamento, LGR
generalizado e contorno das raízes? A resposta é vista a seguir.
```

### Página 25

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=25)

```text
       LGR com Realimentação Positiva
Polos e Zeros de Malha Aberta: não há alteração na regra. Marque
os zeros finitos de 𝐾𝐺 𝑠 𝐻 𝑠 ou 𝐾 ′ 𝐺 𝑠 𝐻 𝑠 como ‘o’ e os polos
finitos como ‘x’.
Número de ramos: não há alteração na regra. O número de ramos é
igual ao número de polos em malha fechada do sistema.
Simetria: não há alteração na regra de simetria com o eixo real.
Segmentos no eixo real: há alteração na regra. A regra foi
anteriormente definida para que a soma dos ângulos dos polos e
zeros reais à direita do segmento desse um múltiplo ímpar de 180∘ ,
por isso um número ímpar de polos e zeros à direita definia um
segmento válido. Como agora deseja-se que a soma dos ângulos dê
um múltiplo de 360∘ , a regra se torna:
```

### Página 26

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=26)

```text
       LGR com Realimentação Positiva
Segmentos no eixo real (continuação): O LGR para sistemas com
realimentação positiva ou valores negativos de 𝐾 existe no eixo real
para segmentos que estejam à esquerda de um número par de
polos e zeros reais em malha aberta.
Neste caso, os segmentos para sistemas com realimentação positiva
são complementares aos dos sistemas com realimentação negativa.
Pontos de início e término: não há alteração na regra. Logo, todos
os ramos do sistema se iniciam nos polos em malha aberta e
terminam nos zeros em malha aberta.
Assíntotas: há alteração na regra. Toda a dedução foi anteriormente
feita levando em conta que a soma angular deve ser um múltiplo
ímpar de 180∘ .
```

### Página 27

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=27)

```text
       LGR com Realimentação Positiva
Assíntotas (continuação): tal alteração não será provada, embora
seja possível seguir os mesmos passos vistos aqui, considerando
agora que a soma angular deve dar um múltiplo de 360°. Assim:
O LGR tende para as retas assintóticas quando o ganho tende a zero
ou a infinito. Além disso, a equação das assíntotas é dada pela
interseção com o eixo real, 𝜎𝑎 , e pelo ângulo, 𝜃𝑎 , da seguinte forma:

                 σ polos finitos − σ zeros finitos
    𝜎𝑎 =
         número de polos finitos − número de zeros finitos

                               𝑛360∘
    𝜃𝑎 =
         número de polos finitos − número de zeros finitos
```

### Página 28

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=28)

```text
       LGR com Realimentação Positiva
Pontos de saída e entrada sobre o eixo real: não há alteração na
dedução dos ganhos 𝐾 ou 𝐾 ′ nos pontos de saída e entrada no eixo
real. Os três métodos previamente apresentados são válidos,
lembrando que a soma angular é igual a um múltiplo de 360∘ .
Cruzamento com o eixo 𝒋𝝎: não há alteração na dedução dos
pontos de cruzamento e seus ganhos 𝐾 ou 𝐾 ′ . Os dois métodos
previamente apresentados são válidos, lembrando que a soma
angular é igual a um múltiplo de 360∘ .
Ângulos de partida e chegada: o ângulo de partida de um polo é:

           𝜃𝑝𝑎𝑟𝑡𝑖𝑑𝑎 =      Σ𝜃𝑧𝑒𝑟𝑜𝑠 − Σ𝜃𝑝𝑜𝑙𝑜𝑠         − 𝑛360∘
                         ângulos dos zeros e polos
                        ao polo complexo analisado
```

### Página 29

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=29)

```text
       LGR com Realimentação Positiva
Ângulos de partida e chegada: o ângulo de chegada a um zero é:

           𝜃𝑐ℎ𝑒𝑔𝑎𝑑𝑎 =      Σ𝜃𝑝𝑜𝑙𝑜𝑠 − Σ𝜃𝑧𝑒𝑟𝑜𝑠         + 𝑛360∘
                         ângulos dos zeros e polos
                        ao zero complexo analisado

Calibrando o LGR (pontos específicos): vale a seguinte regra:
Dada uma reta, procure pelo ponto que resulta numa soma angular
(soma dos ângulos dos zeros menos a soma dos ângulos dos polos)
igual a um múltiplo de 360∘ . O ponto encontrado faz parte do LGR.
 Em seguida, o ganho deste ponto é dado pela divisão do produto
 das distâncias do ponto aos polos pelo produto das distâncias do
                         ponto aos zeros.
```

### Página 30

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=30)

```text
       LGR com Realimentação Positiva
Ao utilizar as seis regras de esboço e as quatro de refinamento
novas, é possível generalizar o LGR para parâmetros distintos de 𝐾
(realimentação negativa e valores negativos do parâmetro ou
realimentação positiva e valores positivos do parâmetro).
Da mesma forma, é possível usar o contorno das raízes com dois ou
mais parâmetros desconhecidos (realimentação negativa e valores
negativos dos parâmetros ou realimentação positiva e valores
positivos dos parâmetros). Em resumo:
• Realimentação    negativa + parâmetros positivos OU
  realimentação positiva + parâmetros negativos ⇒ 2𝑛 + 1 180°;
• Realimentação    negativa + parâmetros negativos            OU
  realimentação positiva + parâmetros positivos ⇒ 𝑛360°.
```

### Página 31

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=31)

```text
      LGR com Realimentação Positiva
Para realimentação negativa + parâmetros positivos       OU
realimentação positiva + parâmetros negativos, tem-se:

              •   𝐾𝐺(𝑠 ′ )𝐻(𝑠 ′ ) = 1

              •   ∠𝐺 𝑠 ′ 𝐻 𝑠 ′ = 2𝑛 + 1 180∘

E, para realimentação negativa + parâmetros negativos OU
realimentação positiva + parâmetros positivos, tem-se:

                  •   𝐾𝐺(𝑠 ′ )𝐻(𝑠 ′ ) = 1

                  •   ∠𝐺 𝑠 ′ 𝐻 𝑠 ′ = 𝑛360∘
```

### Página 32

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=32)

![Diagrama do exercício 3](figuras/tema-09-p32.webp)

```text
      LGR com Realimentação Positiva

Exercício 3: Esboce o LGR para ganhos negativos de 𝐾 do sistema
visto abaixo:
```

### Página 33

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=33)

```text
       LGR com Realimentação Positiva
Considerando valores negativos para o ganho 𝐾 (𝐾 ′ = −𝐾), tem-se:

                     𝐾 ′ 𝑠+3
    𝐾′𝐺 𝑠 𝐻 𝑠 =               = +1 = 1∠𝑛360°
                𝑠 𝑠+1 𝑠+2 𝑠+4

Neste caso, o sistema em malha aberta tem quatro polos reais em
− 4, −2, −1 e 0, além de quatro zeros: um zero real em −3 e três
zeros no infinito.
Os segmentos válidos no eixo real são [−4; −3], [−2; −1] e
[0; +∞]. Assim, um ramo sai do polo em −4 e termina no zero em
− 3; outro ramo sai do polo em 0 e termina no zero em +∞; um par
de ramos sai de −2 e −1 e terminam em zeros no infinito.
```

### Página 34

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=34)

```text
       LGR com Realimentação Positiva
Calculando as assíntotas do LGR, tem-se:

                      −4 − 2 − 1 − −3    4
                 𝜎𝑎 =                 =−
                            4−1          3
                  𝑛360°
             𝜃𝑎 =       = 𝑛120∘ = 0°, 120°, 240°
                  4−1
Além das assíntotas, pode-se encontrar o ponto de saída do eixo
real no segmento −2; −1 . Derivando 𝐾 ′ em função de 𝜎 ,
encontra-se o polinômio 3𝜎 4 + 26𝜎 3 + 77𝜎 2 + 84𝜎 + 24 = 0. A
raiz que se encontra no intervalo é 𝜎1 = −1,61 com ganho 𝐾 ′ =
0,659 ⇒ 𝐾 = −0,659. O único cruzamento com o eixo 𝑗𝜔 é em
zero (𝐾 ′ = 𝐾 = 0) e não há polos e zeros complexos para se calcular
ângulos de partida e chegada.
```

### Página 35

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=35)

![LGR para K negativo](figuras/tema-09-p35.webp)

```text
       LGR com Realimentação Positiva
Assim, o LGR para valores negativos de 𝐾 (valores positivos de 𝐾 ′ ) é:
```

### Página 36

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=36)

![LGR para K positivo](figuras/tema-09-p36.webp)

```text
       LGR com Realimentação Positiva
Comparativamente, o LGR para valores positivos de 𝐾 é:
```

### Página 37

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=37)

![Diagrama do exercício 4](figuras/tema-09-p37.webp)

```text
      LGR com Realimentação Positiva

Exercício 4: Considere o sistema abaixo no qual o ganho 𝐾 ∈
(−∞, +∞). Deseja-se obter o LGR para a faixa de valores de 𝐾 que
garanta a estabilidade do sistema.
```

### Página 38

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=38)

```text
       LGR com Realimentação Positiva
Considerando valores positivos para o ganho 𝐾, tem-se:

                 𝐾 𝑠 − 20
    𝐾𝐺 𝑠 𝐻 𝑠 =              = −1 = 1∠ 2𝑛 + 1 180°
               𝑠 + 10 𝑠 − 5

Neste caso, o sistema em malha aberta tem dois polos reais em −10
e +5, além de um zeros em +20 e outro no infinito.
Os segmentos válidos no eixo real são [+5; +20] e (−∞; −10].
Assim, um ramo sai do polo em +5 e termina no zero em +20 e o
outro ramo sai do polo em −10 e termina no zero em −∞. A única
assíntota tem ângulo de 180°. Não há cruzamentos com o eixo 𝑗𝜔,
pontos de saída e entrada nem ângulos de partida e chegada.
```

### Página 39

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=39)

![LGR para K positivo](figuras/tema-09-p39.webp)

```text
       LGR com Realimentação Positiva
O LGR para valores positivos de 𝐾 é:
```

### Página 40

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=40)

```text
       LGR com Realimentação Positiva
Considerando valores negativos para o ganho 𝐾 (𝐾 ′ = −𝐾), tem-se:
                       ′
         ′
                     𝐾   𝑠 − 20
        𝐾𝐺 𝑠 𝐻 𝑠 =              = +1 = 1∠360°
                   𝑠 + 10 𝑠 − 5

Neste caso, o sistema em malha aberta tem dois polos reais em −10
e +5, além de um zeros em +20 e outro no infinito.
Os segmentos válidos no eixo real são [+20; +∞] e [−10; +5].
Assim, dois ramos saem dos polos em −10 e +5, se encontram no
eixo real e saem para o plano complexo. Se encontram novamente
no eixo real (lado positivo) e terminam nos zeros em +20 e +∞. A
única assíntota tem ângulo de 360°. O cruzamento com o eixo 𝑗𝜔
ocorre para 𝐾 = −5. Não há interesse em avaliar os pontos de
entrada e saída do eixo real.
```

### Página 41

[Ver página no PDF](../Tema_9_Propriedades_LGR.pdf#page=41)

![Faixa estável no LGR para K negativo](figuras/tema-09-p41.webp)

```text
       LGR com Realimentação Positiva
O LGR para valores negativos de 𝐾 é:

O projetista pode, então, escolher a posição desejada dos polos
dentro do intervalo −5 < 𝐾 < −2,5 de forma que o sistema tenha
o comportamento dinâmico desejado.
```
