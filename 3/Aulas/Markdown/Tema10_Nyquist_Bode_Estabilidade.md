# Estabilidade por Nyquist, Bode e LGR

[Script MATLAB original](../Tema10_Nyquist_Bode_Estabilidade.m) · [Índice de aulas](README.md)

Compare a planta instável $G(s)=-10/(s-10)$ com $G_c=-1{,}5$ e a planta estável de terceira ordem com $G_c=62{,}5$. No primeiro caso a malha tem um polo de malha aberta no semiplano direito, então conte as voltas em torno de $-1$ antes de concluir. A equação característica fica $s+5=0$, e a malha fecha estável. No segundo caso o limite de estabilidade é $K=60$, com o par $\pm j\sqrt{11}$, e o ganho ativo $62{,}5$ deixa dois polos no semiplano direito.

Os resultados de simulação são os registrados no script. O arquivo original usa ISO-8859-1.

## Código completo

```matlab
%% Exemplos de Diagrama de Nyquist e Bode para análise de estabilidade

close all
clear all
clc

s = tf('s');

G = -10/(s - 10); % Planta instável
% Gc = -0.5;
Gc = -1.5;

figure(1)
rlocus(-G);

figure(2)
nyquist(Gc*G);

figure(3)
bode(Gc*G);

G = 1/((s+1)*(s+2)*(s+3));
% Gc = 1;
Gc = 1*62.5;

figure(4)
nyquist(Gc*G);
```
