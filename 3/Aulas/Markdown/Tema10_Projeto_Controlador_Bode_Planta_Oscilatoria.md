# Projeto por Bode para planta oscilatória

[Script MATLAB original](../Tema10_Projeto_Controlador_Bode_Planta_Oscilatoria.m) · [Índice de aulas](README.md)

A planta tem polos $-2\pm j10$ e $-10$. A opção ativa é P com $K=1$, que não atende ao requisito de sobressinal nem ao de erro estacionário. Os exemplos comentados dão $T_s\approx1{,}73$ s para I, $1{,}71$ s para PI, $0{,}586$ s para PID ideal e $0{,}661$ s para PID com polo. O PID usa zeros complexos conjugados. Comente o P ativo e habilite a configuração que deseja experimentar.

Os resultados de simulação são os registrados no script. O arquivo original usa ISO-8859-1.

## Código completo

```matlab
% Exemplo do Projeto de Controladores usando o Diagrama de Bode
% Caso de uma planta de 3ª ordem tipo 0 e sem zeros
% Controle mais rápido possível, sendo estável e com Mp% <= 2%
% e_ss nulo para degrau, se possível

%% Inicialização
clear all
close all
clc

s = tf('s');
H = 1;
G = 10/((s^2 + 4*s + 104)*(s + 10));

%% Controle Proporcional (P)
Gc = 1;
% PM = inf / GM = 35dB
% f_passagem = indefinida
% Mp% = 34,3% - NÃO ATENDEU!
% Ts (2%) = 1,74s
% ess (degrau) = 99% - NÃO ATENDEU!

%% Controle Proporcional (PD)
% z = 2*pi*9;
% Gc = 1*10^(-35/20)*(s + z);
% PM = inf / GM = 35dB
% f_passagem = indefinida
% Mp% = 34,8% - NÃO ATENDEU!
% Ts (2%) = 1,73s
% ess (degrau) = 99% - NÃO ATENDEU!

%% Controle Integral (I)
% Gc = 1*10^(+47/20)/s;
% PM = 72,6° / GM = 7,28dB
% f_passagem = 0,35 Hz
% Mp% = 1,56%
% Ts (2%) = 1,73s
% ess (degrau) = 0

%% Controle Proporcional-Integral (PI)
% z = 2*pi*10; % zero alocado na oscilação
% Gc = 1*10^(11/20)*(s + z)/s;
% PM = 74,6° / GM = 7,22dB
% f_passagem = 0,348 Hz
% Mp% = 1,32%
% Ts (2%) = 1,71s
% ess (degrau) = 0

%% Controle Proporcional-Integral-Derivativo (PID)
% z1 = 2 + 10*1i;
% z2 = 2 - 10*1i;
% Gc = 1*10^(+12/20)*(s + z1)*(s + z2)/s;
% PM = 69,5° / GM = inf
% f_passagem = 0,594 Hz
% Mp% = 1,69%
% Ts (2%) = 0,586s
% ess (degrau) = 0

%% Controle Proporcional-Integral-Derivativo (PID) + polo (realização digital)
% z1 = 2 + 10*1i;
% z2 = 2 - 10*1i;
% p = 2*pi*10*0.6;
% Gc = 1*10^(+42/20)*(s + z1)*(s + z2)/(s*(s + p));
% PM = 67,6° / GM = 23,1dB
% f_passagem = 0,505 Hz
% Mp% = 1,99%
% Ts (2%) = 0,661s
% ess (degrau) = 0

%% Plots
FTMA = Gc*G*H;

figure(1)
h = bodeplot(FTMA);
grid on
setoptions(h,'FreqUnits','Hz','PhaseMatching','on');

figure(2)
FTMF = feedback(FTMA, 1, -1);
h = bodeplot(FTMF);
grid on
setoptions(h,'FreqUnits','Hz','PhaseMatching','on');

figure(3)
step(FTMF)

figure(4)
FT_U = feedback(Gc, G*H, -1);
step(FT_U)
```
