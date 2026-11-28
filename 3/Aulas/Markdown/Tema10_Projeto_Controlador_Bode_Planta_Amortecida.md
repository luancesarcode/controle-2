# Projeto por Bode para planta amortecida

[Script MATLAB original](../Tema10_Projeto_Controlador_Bode_Planta_Amortecida.m) · [Índice de aulas](README.md)

O objetivo é $M_p\le 2\%$, erro nulo ao degrau e menor tempo de acomodação entre as alternativas avaliadas. O PI de melhor desempenho entre os três exemplos tem $T_s\approx1{,}09$ s. O PID ideal chega a $0{,}346$ s e o PID com polo a $0{,}394$ s, conforme os comentários do arquivo. Todas as atribuições de `Gc` estão comentadas, então habilite uma configuração e seus parâmetros antes de executar a seção de gráficos.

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
G = 10/((s + 2)*(s + 5)*(s + 10));

%% Controle Proporcional (P)
% Gc = 1*10^(+15.5/20);
% PM = inf / GM = 26,5dB
% f_passagem = indefinida
% Mp% = 1,83%
% Ts (2%) = 1,06s
% ess (degrau) = 62,7% - NÃO ATENDEU!

%% Controle Integral (I)
% Gc = 1*10^(+14.5/20)/s;
% PM = 66,9° / GM = 18,3dB
% f_passagem = 0,0813 Hz
% Mp% = 1,79%
% Ts (2%) = 4,03s
% ess (degrau) = 0

%% Controle Proporcional-Integral (PI)
% Tentativa 1 (INTERMEDIÁRIO):
% z = 2*pi*0.26; % Manter a Margem de Fase do I, aumentando f_passagem
% Gc = 1*10^(20.5/20)*(s + z)/s;
% PM = 66,2° / GM = 18dB
% f_passagem = 0,282 Hz
% Mp% = 2%
% Ts (2%) = 1,13s
% ess (degrau) = 0

% Tentativa 2 (PIOR):
% z = 2; % Cancelando o polo mais lento não-nulo
% Gc = 1*10^(17/20)*(s + z)/s;
% PM = 67,1° / GM = 20,5dB
% f_passagem = 0,216 Hz
% Mp% = 1,95%
% Ts (2%) = 1,53s
% ess (degrau) = 0

% Tentativa 3 (MELHOR):
% z = 2*pi*0.25; % Buscando algum zero mais lento que a Tentativa 1
% Gc = 1*10^(21/20)*(s + z)/s;
% PM = 66,2° / GM = 17,6dB
% f_passagem = 0,293 Hz
% Mp% = 1,9%
% Ts (2%) = 1,09s
% ess (degrau) = 0

%% Controle Proporcional-Integral-Derivativo (PID)
% z1 = 2.8;
% z2 = 2.7;
% Gc = 1*10^(18.2/20)*(s + z1)*(s + z2)/s;
% PM = 67,4° / GM = inf
% f_passagem = 0,976 Hz
% Mp% = 1,99%
% Ts (2%) = 0,346s
% ess (degrau) = 0

%% Controle Proporcional-Integral-Derivativo (PID) + polo (realização digital)
% z1 = 2.8;
% z2 = 2.7;
% p = 2*pi*10;
% Gc = 1*10^(52.7/20)*(s + z1)*(s + z2)/(s*(s + p));
% PM = 66,8° / GM = 22dB
% f_passagem = 0,832 Hz
% Mp% = 1,98%
% Ts (2%) = 0,394s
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
