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