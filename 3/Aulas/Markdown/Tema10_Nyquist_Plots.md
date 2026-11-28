# Mapeamento do contorno de Nyquist

[Script MATLAB original](../Tema10_Nyquist_Plots.m) · [Índice de aulas](README.md)

Compara o comando `nyquist` com a avaliação direta do contorno para dez combinações de polos e zeros. O vetor do contorno percorre o eixo imaginário de baixo para cima e retorna pelo semicírculo à direita. Compare os sentidos das curvas para $1/(s+1)$ e $1/(s-1)$ e use o ponto $-1$ quando analisar realimentação negativa. Os exemplos com zeros isolados são funções impróprias usadas para ilustrar o mapeamento.

Os resultados de simulação são os registrados no script. O arquivo original usa ISO-8859-1.

## Código completo

```matlab
%% Exemplos de Diagramas de Nyquist genéricos para fins didáticos
close all
clear all
clc

s = tf('s');
wp = 1i*logspace(-2, +5, 100);
wn = -1i*logspace(+5, -2, 100);
w0 = 0;
ang = (pi/2)*linspace(+1, -1, 100);
wc = (10^5)*exp(1i*ang);
w = [wn 0 wp wc];

%% Zero do lado esquerdo
sistema = (s + 1);
figure(1)
nyquist(sistema);
sistema1 = (w + 1);
figure(2)
plot(sistema1, 'b')
hold on
plot(0, 0, '+r', -1, 0, '+w')

%% Zero do lado direito
sistema = (s - 1);
figure(3)
nyquist(sistema);
sistema1 = (w - 1);
figure(4)
plot(sistema1)
hold on
plot(0, 0, '+r', -1, 0, '+w')

%% Polo do lado esquerdo
sistema = 1/(s + 1);
figure(5)
nyquist(sistema);
sistema1 = 1./(w + 1);
figure(6)
plot(sistema1)
hold on
plot(0, 0, '+r', -1, 0, '+w')

%% Polo do lado direito
sistema = 1/(s - 1);
figure(7)
nyquist(sistema);
sistema1 = 1./(w - 1);
figure(8)
plot(sistema1)
hold on
plot(0, 0, '+r', -1, 0, '+w')

%% Zero do lado esquerdo e polo do lado esquerdo
sistema = (s + 10)/(s + 1);
figure(9)
nyquist(sistema);
sistema1 = (w + 10)./(w + 1);
figure(10)
plot(sistema1)
hold on
plot(0, 0, '+r', -1, 0, '+w')

%% Zero do lado esquerdo e polo do lado direito
sistema = (s + 10)/(s - 1);
figure(11)
nyquist(sistema);
sistema1 = (w + 10)./(w - 1);
figure(12)
plot(sistema1)
hold on
plot(0, 0, '+r', -1, 0, '+w')

%% Zero do lado direito e polo do lado esquerdo
sistema = (s - 10)/(s + 1);
figure(13)
nyquist(sistema);
sistema1 = (w - 10)./(w + 1);
figure(14)
plot(sistema1)
hold on
plot(0, 0, '+r', -1, 0, '+w')

%% Zero do lado direito e polo do lado direito
sistema = (s - 10)/(s - 1);
figure(15)
nyquist(sistema);
sistema1 = (w - 10)./(w - 1);
figure(16)
plot(sistema1)
hold on
plot(0, 0, '+r', -1, 0, '+w')

%% Zero do lado esquerdo e um par de polos do lado direito
sistema = (s + 10)/(s^2 - s + 1);
figure(17)
nyquist(sistema);
sistema1 = (w + 10)./(w.^2 - w + 1);
figure(18)
plot(sistema1)
hold on
plot(0, 0, '+r', -1, 0, '+w')


%% Zero do lado direito e um par de polos do lado esquerdo
sistema = (s - 10)/(s^2 + s + 1);
figure(19)
nyquist(sistema);
sistema1 = (w - 10)./(w.^2 + w + 1);
figure(20)
plot(sistema1)
hold on
plot(0, 0, '+r', -1, 0, '+w')
```
