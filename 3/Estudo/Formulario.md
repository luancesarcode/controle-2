# Formulário · Engenharia de Controle 2

[Índice geral](../README.md) · [Roteiro](Roteiro.md) · [Provas](../Provas/Markdown/README.md)

## Malha fechada, tipo e erro estacionário

Para realimentação negativa, ramo direto $G_cG$ e sensor $H$, o ganho de laço (FTMA) é $L=G_cGH$. A transferência da referência à saída é $T=G_cG/(1+L)$. A equação característica vem de $1+L=0$. Para $H=1$, $T=L/(1+L)$ e $E=R/(1+L)$. Para $H\ne1$, $E=R-HY$ é o erro no somador.

O teorema do valor final usa $e_{ss}=\lim_{s\to0}sE(s)$ quando os polos de $sE(s)$ estão no semiplano esquerdo. Para rastreamento estável com sensor unitário, conte polos líquidos na origem do ramo direto. As constantes estáticas são $K_{\rm pos}=\lim L$, $K_v=\lim sL$ e $K_a=\lim s^2L$, com $s\to0$.

| Tipo | Degrau unitário | Rampa unitária | Parábola unitária, $r(t)=t^2/2$ |
| --- | --- | --- | --- |
| 0 | $1/(1+K_{\rm pos})$ | Sem limite finito | Sem limite finito |
| 1 | $0$ | $1/K_v$ | Sem limite finito |
| 2 | $0$ | $0$ | $1/K_a$ |

## Resposta de segunda ordem

Para o modelo padrão sem zeros e $0<\zeta<1$, use $M_p(\%)=100e^{-\pi\zeta/\sqrt{1-\zeta^2}}$. Defina $m=M_p(\%)/100$. Assim, $\zeta=-\ln(m)/\sqrt{\pi^2+\ln^2(m)}$. Os polos são $s_d=-\zeta\omega_n\pm j\omega_n\sqrt{1-\zeta^2}$.

- Para polos dominantes subamortecidos, uma estimativa usual de $T_s(2\%)$ é $4/(\zeta\omega_n)$. Nas resoluções de **2023.2 Q1d** e **2024.2 Q1b**, usa-se $3{,}716/(\zeta\omega_n)$ para $M_p\approx5\%$. Reproduza o ajuste usado na questão ao comparar com esses gabaritos.
- No caso crítico sem zeros, o modelo reduzido $\omega_n^2/(s+\omega_n)^2$ tem erro ao degrau $(1+\omega_nt)e^{-\omega_nt}$. Igualar à faixa de 2% dá $T_s\approx5{,}834/\omega_n$. As resoluções de **2021.2 Q1** e **2024.2 Q1a** usam o ajuste $5{,}88/\omega_n$.
- Inspecione polos e zeros adicionais e o ganho estático ao reduzir a ordem. Uma separação de cinco vezes na distância ao eixo imaginário é uma regra prática da disciplina. Confira zeros próximos, quase cancelamentos e a resposta ao degrau completa quando possível.

## LGR

Use $k>0$ e escreva $kF(s)=-1$ ou $kF(s)=+1$ depois de isolar o sinal efetivo do laço. Para $-1$, a soma de ângulos $\sum\arg(s_d-z_i)-\sum\arg(s_d-p_i)$ é múltiplo ímpar de $180^\circ$. Para $+1$, é múltiplo de $360^\circ$. Em ambos, $k=1/\lvert F(s_d)\rvert$.

1. Marque polos e zeros com multiplicidade. Os ramos partem dos polos e terminam nos zeros finitos ou no infinito. Para coeficientes reais, o LGR é simétrico em relação ao eixo real.
2. Conte polos e zeros reais à direita. Use paridade ímpar para $-1$ e par para $+1$. Se $n>m$, o centro das assíntotas é $(\sum p_i-\sum z_i)/(n-m)$. Divida os ângulos da condição por $n-m$ para obter os ângulos das assíntotas.
3. Para polo real duplo, derive a equação do ganho $k(\sigma)$ e imponha $dk/d\sigma=0$. Confirme o ramo e o sinal do ganho. Equivalentemente, imponha $\Delta(\sigma)=\Delta'(\sigma)=0$ para uma raiz dupla sem singularidade.
4. Para polo complexo desejado, calcule a fase dos fatores já conhecidos com quadrantes corretos, resolva a contribuição do zero e só então calcule o módulo. Para um zero real em $-z$ e polo-alvo superior $s_d=\sigma+j\omega_d$, use $\theta=\arg(\sigma+z+j\omega_d)$. Confira os polos restantes depois do projeto.
5. Para cruzar o eixo imaginário, use Routh ou imponha $\Delta(j\omega)=0$. Para LGR generalizado, escreva $\Delta(s)=D_0(s)+aD_1(s)$ e trate o parâmetro $a$ como ganho sobre $D_1/D_0$.

## Projeto por Bode

Use $\omega=2\pi f$. A magnitude é $M(f)=20\log_{10}\lvert L(j2\pi f)\rvert$ e o fator multiplicativo para deslocamento $\Delta M$ é $10^{\Delta M/20}$. Na passagem $f_c$, leia a fase para obter $\mathrm{MF}=180^\circ+\arg L(j2\pi f_c)$ no cruzamento usual. Na fase $-180^\circ$, leia $M(f_\pi)$ para obter $\mathrm{MG}=-M(f_\pi)$ em dB. Sem cruzamento, indique que a frequência correspondente é indefinida e use a convenção de margem aplicável à questão.

| Fator com ganho positivo | Módulo para $s=j\omega$ | Fase |
| --- | --- | --- |
| $K$ | $K$ | $0^\circ$ |
| $1/s$ | $1/\omega$ | $-90^\circ$ |
| $s+z$, $z>0$ | $\sqrt{z^2+\omega^2}$ | $\arctan(\omega/z)$ |
| $(s+z)/s$ | $\sqrt{z^2+\omega^2}/\omega$ | $\arctan(\omega/z)-90^\circ$ |
| $(s+z)^2/s$ | $(z^2+\omega^2)/\omega$ | $2\arctan(\omega/z)-90^\circ$ |

Para planta sem zeros e laço de referência com controlador e sensor unitários, o patamar de baixa frequência dá $\lvert G(0)\rvert$ para tipo 0. A inclinação inicial identifica o número de integradores e a inclinação final dá o grau relativo. Cada polo líquido contribui com $-20$ dB/década na assíntota correspondente. Observe as hipóteses sobre zeros, atrasos, ganho DC e frequência inicial do gráfico ao interpretar a fase.

**Procedimento de projeto.** Defina $\phi_{\rm alvo}=\mathrm{MF}_{\rm desejada}-180^\circ$. Some a fase da curva de referência e a dos fatores que está acrescentando. Escolha $f_c$ e o zero que produzem a fase-alvo. Para P, leia $\phi_{\rm alvo}$ na curva de referência. Para I aplicado sobre a planta, leia $\phi_{\rm alvo}+90^\circ$. Para PI aplicado sobre a planta, a fase necessária do zero é $\theta=\phi_{\rm alvo}-\arg G(j\omega_c)+90^\circ$. Um zero real estritamente negativo requer $0<\theta<90^\circ$, com $z=\omega_c/\tan\theta$. Se o gráfico já inclui $1/s$, some apenas a contribuição do zero e do ganho. Na escolha $z=\omega_c$, cada zero real simples acrescenta $45^\circ$. Termine calculando

$$
K=\frac{1}{\lvert L_{\rm ref}(j\omega_c)\rvert\cdot\lvert F(j\omega_c)\rvert},
$$

onde $F$ contém apenas os fatores adicionados sem ganho. Isso força 0 dB na passagem. Confira a estabilidade e compare a rapidez pela passagem em condições de dinâmica e margens semelhantes.

## Nyquist

A convenção da disciplina é $N=Z-P$, com voltas horárias positivas em torno de $-1$. Conte $P$ polos no semiplano direito em malha aberta e use o contorno completo para obter $N$. A estabilidade assintótica exige $Z=N+P=0$, sem polos no eixo imaginário em malha fechada nem modos instáveis mascarados. Desvie o contorno de polos sobre o eixo imaginário. Margens de Bode são medidas locais. Em casos com polos instáveis, atrasos ou cruzamentos múltiplos, confirme estabilidade pelo Nyquist ou pelos polos.

## Ziegler–Nichols

**Malha aberta.** Aplica-se à curva de reação em S. Trace a tangente no ponto de maior inclinação. $L$ é o atraso aparente, lido no encontro da tangente com o nível inicial. $R$ é a inclinação normalizada pela amplitude do degrau de entrada. Para degrau unitário, é a própria inclinação.

| Controlador | $K_p$ | $T_i$ | $T_d$ |
| --- | --- | --- | --- |
| P | $1/(RL)$ | — | — |
| PI | $0{,}9/(RL)$ | $L/0{,}3$ | — |
| PID | $1{,}2/(RL)$ | $2L$ | $L/2$ |

**Malha fechada.** Feche a malha com controlador P e identifique o ganho crítico $K_{\rm cr}$ do controlador e o período $P_{\rm cr}=2\pi/\omega_{\rm cr}$ de oscilação sustentada. Por exemplo, se $\Delta=s^3+as^2+bs+c+dK$ com $a,b>0$, a fronteira de um par imaginário satisfaz $ab=c+dK_{\rm cr}$ e $\omega_{\rm cr}=\sqrt b$. Verifique se é a fronteira encontrada ao partir da região estável.

| Controlador | $K_p$ | $T_i$ | $T_d$ |
| --- | --- | --- | --- |
| P | $0{,}50K_{\rm cr}$ | — | — |
| PI | $0{,}45K_{\rm cr}$ | $P_{\rm cr}/1{,}2$ | — |
| PID | $0{,}60K_{\rm cr}$ | $P_{\rm cr}/2$ | $P_{\rm cr}/8$ |

Converta o PID ideal para a forma paralela com $K_i=K_p/T_i$ e $K_d=K_pT_d$. Na tabela de malha fechada, $T_i=4T_d$. Portanto, $G_c=K_d(s+z)^2/s$ com $z=1/(2T_d)=4/P_{\rm cr}$.

## Aspectos práticos

- **Atraso.** Em frequência, $e^{-st_d}$ acrescenta $-360^\circ f t_d$ e tem ganho de 0 dB. Ver [Padé e limites da aproximação](../Aulas/Markdown/tema-11.md#atraso-e-aproximação-de-padé).
- **Modelo interno.** Para rastrear em regime permanente com malha estável, relacione o denominador do sinal com os modos do ramo direto. Degrau, rampa e senoide de frequência $\omega_0$ pedem, respectivamente, fatores $s$, $s^2$ e $s^2+\omega_0^2$ no denominador.
- **Saturação.** Com clamping, congele o estado integral enquanto o bloco estiver limitando a saída e retome a integração quando a condição terminar. Veja a variante específica da [Q2 de 2023.1](../Provas/Markdown/2023.1/questoes.md).
- **Cascata.** Projete a interna primeiro. A externa gera a referência da interna, com $f_{c,\rm ext}\lesssim f_{c,\rm int}/10$ na regra da disciplina.
- **Feedforward.** Use a perturbação medida para gerar uma ação que cancele seu efeito no modelo. No [Buck da aula](../Aulas/Markdown/tema-11.md#cascata-buck-e-feedforward), somar $V/V_g$ à razão cíclica da malha de corrente cancela o termo de tensão de saída no modelo do indutor.
