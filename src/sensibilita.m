clear
close all
clc

syms s;

load('dennum.mat')

%% Sallen Key

% Definire le variabili simboliche
syms s R1 R3 C2 C4 K real

% Definire la funzione di trasferimento N(s)
numeratore = K / (R1 * R3 * C2 * C4);
denominatore = s^2 + s * (1/(R3*C4) + 1/(R1*C2) + 1/(R3*C2) - K/(R3*C4)) + 1/(R1*R3*C2*C4);
N_s = numeratore / denominatore;

% Calcolare la sensibilità per ogni parametro
S_N_R1 = simplify((R1 / N_s) * diff(N_s, R1));
S_N_R3 = simplify((R3 / N_s) * diff(N_s, R3));
S_N_C2 = simplify((C2 / N_s) * diff(N_s, C2));
S_N_C4 = simplify((C4 / N_s) * diff(N_s, C4));
S_N_K = simplify((K / N_s) * diff(N_s, K));

% Valori numerici per la valutazione delle sensibilità
% R1(Ohm) R3(Ohm)  C2(F)   C4(F)     w(rad/s)      Q            H03
%   2700  3900    2.7e-09  2.2e-09  126442.3596     0.5447     1.0000

R1_val = 2700;  % Ohm
R3_val = 3900;  % Ohm
C2_val = 2.7e-09;  % Farad
C4_val = 2.2e-09;  % Farad
K_val = 1; % Unità

% Creare un intervallo di frequenze per l'analisi
w = logspace(3, 7, 1000);  % Intervallo di frequenze in rad/s
s_values = 1i * w;

% Valutare le funzioni di sensibilità in funzione della frequenza
S_N_R1_eval = double(subs(S_N_R1, {R1, R3, C2, C4, K, s}, {R1_val, R3_val, C2_val, C4_val, K_val, s_values}));
S_N_R3_eval = double(subs(S_N_R3, {R1, R3, C2, C4, K, s}, {R1_val, R3_val, C2_val, C4_val, K_val, s_values}));
S_N_C2_eval = double(subs(S_N_C2, {R1, R3, C2, C4, K, s}, {R1_val, R3_val, C2_val, C4_val, K_val, s_values}));
S_N_C4_eval = double(subs(S_N_C4, {R1, R3, C2, C4, K, s}, {R1_val, R3_val, C2_val, C4_val, K_val, s_values}));
S_N_K_eval = double(subs(S_N_K, {R1, R3, C2, C4, K, s}, {R1_val, R3_val, C2_val, C4_val, K_val, s_values}));

% Calcolare la parte reale e immaginaria delle sensibilità
real_R1 = real(S_N_R1_eval);
imag_R1 = imag(S_N_R1_eval);
real_R3 = real(S_N_R3_eval);
imag_R3 = imag(S_N_R3_eval);
real_C2 = real(S_N_C2_eval);
imag_C2 = imag(S_N_C2_eval);
real_C4 = real(S_N_C4_eval);
imag_C4 = imag(S_N_C4_eval);
real_K = real(S_N_K_eval);
imag_K = imag(S_N_K_eval);

% Grafico in magnitudine reale e immaginaria
figure; 

subplot(2, 1, 1); % Parte reale
semilogx(w, real_R1, 'b', 'DisplayName', 'Re(S^N_{R1})');
hold on;
semilogx(w, real_R3, 'r', 'DisplayName', 'Re(S^N_{R3})');
semilogx(w, real_C2, 'g', 'DisplayName', 'Re(S^N_{C2})');
semilogx(w, real_C4, 'm', 'DisplayName', 'Re(S^N_{C4})');
semilogx(w, real_K, 'k', 'DisplayName', 'Re(S^N_{K})');
grid on;
xlabel('Frequenza (rad/s)');
ylabel('Parte Reale');
title('Sensibilità rispetto a ogni parametro del Sallen Key');
legend('show');

subplot(2, 1, 2); % Parte immaginaria
semilogx(w, imag_R1, 'b', 'DisplayName', 'Im(S^N_{R1})');
hold on;
semilogx(w, imag_R3, 'r', 'DisplayName', 'Im(S^N_{R3})');
semilogx(w, imag_C2, 'g', 'DisplayName', 'Im(S^N_{C2})');
semilogx(w, imag_C4, 'm', 'DisplayName', 'Im(S^N_{C4})');
semilogx(w, imag_K, 'k', 'DisplayName', 'Im(S^N_{K})');
grid on;
xlabel('Frequenza (rad/s)');
ylabel('Parte Immaginaria');
legend('show');
%% IGSA
% Definire le variabili simboliche
syms s R5 R6 C1 C2 C3 real

% Definire la funzione di trasferimento N(s)
numeratore = -s^2 * C1 / C2;
denominatore = s^2 + s * (1/R6) * (C1/(C2*C3) + 1/C2 + 1/C3) + 1/(R5*R6*C2*C3);
N_s = numeratore / denominatore;

% Calcolare la sensibilità per ogni parametro
S_N_R5 = simplify((R5 / N_s) * diff(N_s, R5));
S_N_R6 = simplify((R6 / N_s) * diff(N_s, R6));
S_N_C1 = simplify((C1 / N_s) * diff(N_s, C1));
S_N_C2 = simplify((C2 / N_s) * diff(N_s, C2));
S_N_C3 = simplify((C3 / N_s) * diff(N_s, C3));

%  Valori numerici per la valutazione delle sensibilità
%  C1(F)      C2(F)      C3(F)    R5(Ohm) R6(Ohm)   w(rad/s)       Q         H04 
%  4.7e-07    4.7e-07    3.3e-08  15000    270000   126.1730     0.5430     1.0000 
R5_val = 15000;  % Ohm
R6_val = 270000;  % Ohm
C1_val = 4.7e-07;  % Farad
C2_val = 4.7e-07;  % Farad
C3_val = 3.3e-08;  % Farad

% Creare un intervallo di frequenze per l'analisi, limitato a 10 rad/s
w = logspace(0, 4, 1000);  % Intervallo di frequenze in rad/s
s_values = 1i * w;

% Valutare le funzioni di sensibilità in funzione della frequenza
S_N_R5_eval = double(subs(S_N_R5, {R5, R6, C1, C2, C3, s}, {R5_val, R6_val, C1_val, C2_val, C3_val, s_values}));
S_N_R6_eval = double(subs(S_N_R6, {R5, R6, C1, C2, C3, s}, {R5_val, R6_val, C1_val, C2_val, C3_val, s_values}));
S_N_C1_eval = double(subs(S_N_C1, {R5, R6, C1, C2, C3, s}, {R5_val, R6_val, C1_val, C2_val, C3_val, s_values}));
S_N_C2_eval = double(subs(S_N_C2, {R5, R6, C1, C2, C3, s}, {R5_val, R6_val, C1_val, C2_val, C3_val, s_values}));
S_N_C3_eval = double(subs(S_N_C3, {R5, R6, C1, C2, C3, s}, {R5_val, R6_val, C1_val, C2_val, C3_val, s_values}));

real_R5 = real(S_N_R5_eval);
imag_R5 = imag(S_N_R5_eval);
real_R6 = real(S_N_R6_eval);
imag_R6 = imag(S_N_R6_eval);
real_C1 = real(S_N_C1_eval);
imag_C1 = imag(S_N_C1_eval);
real_C2 = real(S_N_C2_eval);
imag_C2 = imag(S_N_C2_eval);
real_C3 = real(S_N_C3_eval);
imag_C3 = imag(S_N_C3_eval);

% Grafico in magnitudine reale e immaginaria
figure;

subplot(2, 1, 1); % Parte reale
semilogx(w, real_R5, 'b', 'DisplayName', 'Re(S^N_{R5})');
hold on;
semilogx(w, real_R6, 'r', 'DisplayName', 'Re(S^N_{R6})');
semilogx(w, real_C1, 'g', 'DisplayName', 'Re(S^N_{C1})');
semilogx(w, real_C2, 'm', 'DisplayName', 'Re(S^N_{C2})');
semilogx(w, real_C3, 'k', 'DisplayName', 'Re(S^N_{C3})');
grid on;
xlabel('Frequenza (rad/s)');
ylabel('Parte Reale');
title(' Sensibilità rispetto a ogni parametro del Infinite Gain');
legend('show');

subplot(2, 1, 2); % Parte immaginaria
semilogx(w, imag_R5, 'b', 'DisplayName', 'Im(S^N_{R5})');
hold on;
semilogx(w, imag_R6, 'r', 'DisplayName', 'Im(S^N_{R6})');
semilogx(w, imag_C1, 'g', 'DisplayName', 'Im(S^N_{C1})');
semilogx(w, imag_C2, 'm', 'DisplayName', 'Im(S^N_{C2})');
semilogx(w, imag_C3, 'k', 'DisplayName', 'Im(S^N_{C3})');
grid on;
xlabel('Frequenza (rad/s)');
ylabel('Parte Immaginaria');

legend('show');

%% State Variable

% Definire le variabili simboliche
syms s R1 R2 R3 R4 R5 R6 C1 C2 real

% Definire la funzione di trasferimento N(s)
numeratore = s^2 * (1 + R6/R5) / (1 + R3/R4);
denominatore = s^2 + s/(R1*C1) * (1 + R6/R5) / (1 + R4/R3) + (R6/R5) / (R1*R2*C1*C2);
N_s = numeratore / denominatore;

% Calcolare la sensibilità per ogni parametro
S_N_R1 = simplify((R1 / N_s) * diff(N_s, R1));
S_N_R2 = simplify((R2 / N_s) * diff(N_s, R2));
S_N_R3 = simplify((R3 / N_s) * diff(N_s, R3));
S_N_R4 = simplify((R4 / N_s) * diff(N_s, R4));
S_N_R5 = simplify((R5 / N_s) * diff(N_s, R5));
S_N_R6 = simplify((R6 / N_s) * diff(N_s, R6));
S_N_C1 = simplify((C1 / N_s) * diff(N_s, C1));
S_N_C2 = simplify((C2 / N_s) * diff(N_s, C2));

% % Valori numerici per la valutazione delle sensibilità
% R(Ohm)   C(F)    R3(Ohm)  R4(Ohm)   R5(Ohm)  R6(Ohm)   w(rad/s)   Q      H02
% 2200    2.2e-07  3300     68000     270000    1000     125.7398  1.3101  0.9572
R1_val = 2200;  % Ohm
R2_val = 2200;  % Ohm
R3_val = 3300 ;  % Ohm
R4_val = 68000;  % Ohm
R5_val = 270000;  % Ohm
R6_val = 1000;  % Ohm
C1_val = 2.2e-07 ;  % Farad
C2_val = 2.2e-07 ;  % Farad

% Creare un intervallo di frequenze per l'analisi, limitato a 10 rad/s
w = logspace(0, 4, 1000);  % Intervallo di frequenze in rad/s
s_values = 1i * w;

% Valutare le funzioni di sensibilità in funzione della frequenza
S_N_R1_eval = double(subs(S_N_R1, {R1, R2, R3, R4, R5, R6, C1, C2, s}, {R1_val, R2_val, R3_val, R4_val, R5_val, R6_val, C1_val, C2_val, s_values}));
S_N_R2_eval = double(subs(S_N_R2, {R1, R2, R3, R4, R5, R6, C1, C2, s}, {R1_val, R2_val, R3_val, R4_val, R5_val, R6_val, C1_val, C2_val, s_values}));
S_N_R3_eval = double(subs(S_N_R3, {R1, R2, R3, R4, R5, R6, C1, C2, s}, {R1_val, R2_val, R3_val, R4_val, R5_val, R6_val, C1_val, C2_val, s_values}));
S_N_R4_eval = double(subs(S_N_R4, {R1, R2, R3, R4, R5, R6, C1, C2, s}, {R1_val, R2_val, R3_val, R4_val, R5_val, R6_val, C1_val, C2_val, s_values}));
S_N_R5_eval = double(subs(S_N_R5, {R1, R2, R3, R4, R5, R6, C1, C2, s}, {R1_val, R2_val, R3_val, R4_val, R5_val, R6_val, C1_val, C2_val, s_values}));
S_N_R6_eval = double(subs(S_N_R6, {R1, R2, R3, R4, R5, R6, C1, C2, s}, {R1_val, R2_val, R3_val, R4_val, R5_val, R6_val, C1_val, C2_val, s_values}));
S_N_C1_eval = double(subs(S_N_C1, {R1, R2, R3, R4, R5, R6, C1, C2, s}, {R1_val, R2_val, R3_val, R4_val, R5_val, R6_val, C1_val, C2_val, s_values}));
S_N_C2_eval = double(subs(S_N_C2, {R1, R2, R3, R4, R5, R6, C1, C2, s}, {R1_val, R2_val, R3_val, R4_val, R5_val, R6_val, C1_val, C2_val, s_values}));

real_R1 = real(S_N_R1_eval);
imag_R1 = imag(S_N_R1_eval);
real_R2 = real(S_N_R2_eval);
imag_R2 = imag(S_N_R2_eval);
real_R3 = real(S_N_R3_eval);
imag_R3 = imag(S_N_R3_eval);
real_R4 = real(S_N_R4_eval);
imag_R4 = imag(S_N_R4_eval);
real_R5 = real(S_N_R5_eval);
imag_R5 = imag(S_N_R5_eval);
real_R6 = real(S_N_R6_eval);
imag_R6 = imag(S_N_R6_eval);
real_C1 = real(S_N_C1_eval);
imag_C1 = imag(S_N_C1_eval);
real_C2 = real(S_N_C2_eval);
imag_C2 = imag(S_N_C2_eval);


figure; 

subplot(2, 1, 1); % Parte reale
semilogx(w, real_R1, 'b', 'DisplayName', 'Re(S^N_{R1})');
hold on;
semilogx(w, real_R2, 'r', 'DisplayName', 'Re(S^N_{R2})');
semilogx(w, real_R3, 'g', 'DisplayName', 'Re(S^N_{R3})');
semilogx(w, real_R4, 'm', 'DisplayName', 'Re(S^N_{R4})');
semilogx(w, real_R5, 'k', 'DisplayName', 'Re(S^N_{R5})');
semilogx(w, real_R6, 'c', 'DisplayName', 'Re(S^N_{R6})');
semilogx(w, real_C1, 'y', 'DisplayName', 'Re(S^N_{C1})');
semilogx(w, real_C2, 'color', [0.5 0.5 0], 'DisplayName', 'Re(S^N_{C2})');
grid on;
xlabel('Frequenza (rad/s)');
ylabel('Parte Reale');
title(' Sensibilità rispetto a ogni parametro del State Variable');
legend('show');

subplot(2, 1, 2); % Parte immaginaria
semilogx(w, imag_R1, 'b', 'DisplayName', 'Im(S^N_{R1})');
hold on;
semilogx(w, imag_R2, 'r', 'DisplayName', 'Im(S^N_{R2})');
semilogx(w, imag_R3, 'g', 'DisplayName', 'Im(S^N_{R3})');
semilogx(w, imag_R4, 'm', 'DisplayName', 'Im(S^N_{R4})');
semilogx(w, imag_R5, 'k', 'DisplayName', 'Im(S^N_{R5})');
semilogx(w, imag_R6, 'c', 'DisplayName', 'Im(S^N_{R6})');
semilogx(w, imag_C1, 'y', 'DisplayName', 'Im(S^N_{C1})');
semilogx(w, imag_C2, 'color', [0.5 0.5 0], 'DisplayName', 'Im(S^N_{C2})');
grid on;
xlabel('Frequenza (rad/s)');
ylabel('Parte Immaginaria');

legend('show');

%% TOW THOMAS

% Definire le variabili simboliche
syms s R1 R2 R3 R4 C1 C2 real

% Definire la funzione di trasferimento N(s)
numeratore = 1 / (R2 * R4 * C1 * C2);
denominatore = s^2 + s / (R1 * C1) + 1 / (R2 * R3 * C1 * C2);
N_s = numeratore / denominatore;

% Calcolare la sensibilità per ogni parametro
S_N_R1 = simplify((R1 / N_s) * diff(N_s, R1));
S_N_R2 = simplify((R2 / N_s) * diff(N_s, R2));
S_N_R3 = simplify((R3 / N_s) * diff(N_s, R3));
S_N_R4 = simplify((R4 / N_s) * diff(N_s, R4));
S_N_C1 = simplify((C1 / N_s) * diff(N_s, C1));
S_N_C2 = simplify((C2 / N_s) * diff(N_s, C2));

%  Valori numerici per la valutazione delle sensibilità
% R1(Ohm) R2(Ohm) R(Ohm) C1(F)    C2(F)     w(rad/s)       Q            H01
% 2200     1500    2700  4.7e-09  3.3e-09   126173.0465     1.3046     1.0000
R1_val =  2200  ;  % Ohm
R2_val = 1500;  % Ohm
R3_val = 2700;  % Ohm
R4_val = 2700;  % Ohm
C1_val = 4.7e-09;  % Farad
C2_val = 3.3e-09;  % Farad

% Creare un intervallo di frequenze per l'analisi, limitato a 10 rad/s
w = logspace(3, 7, 1000);  % Intervallo di frequenze in rad/s
s_values = 1i * w;

% Valutare le funzioni di sensibilità in funzione della frequenza
S_N_R1_eval = double(subs(S_N_R1, {R1, R2, R3, R4, C1, C2, s}, {R1_val, R2_val, R3_val, R4_val, C1_val, C2_val, s_values}));
S_N_R2_eval = double(subs(S_N_R2, {R1, R2, R3, R4, C1, C2, s}, {R1_val, R2_val, R3_val, R4_val, C1_val, C2_val, s_values}));
S_N_R3_eval = double(subs(S_N_R3, {R1, R2, R3, R4, C1, C2, s}, {R1_val, R2_val, R3_val, R4_val, C1_val, C2_val, s_values}));
S_N_R4_eval = double(subs(S_N_R4, {R1, R2, R3, R4, C1, C2, s}, {R1_val, R2_val, R3_val, R4_val, C1_val, C2_val, s_values}));
S_N_C1_eval = double(subs(S_N_C1, {R1, R2, R3, R4, C1, C2, s}, {R1_val, R2_val, R3_val, R4_val, C1_val, C2_val, s_values}));
S_N_C2_eval = double(subs(S_N_C2, {R1, R2, R3, R4, C1, C2, s}, {R1_val, R2_val, R3_val, R4_val, C1_val, C2_val, s_values}));

real_R1 = real(S_N_R1_eval);
imag_R1 = imag(S_N_R1_eval);
real_R2 = real(S_N_R2_eval);
imag_R2 = imag(S_N_R2_eval);
real_R3 = real(S_N_R3_eval);
imag_R3 = imag(S_N_R3_eval);
real_R4 = real(S_N_R4_eval);
imag_R4 = imag(S_N_R4_eval);
real_C1 = real(S_N_C1_eval);
imag_C1 = imag(S_N_C1_eval);
real_C2 = real(S_N_C2_eval);
imag_C2 = imag(S_N_C2_eval);

% Grafico in parte reale e immaginaria
figure;

subplot(2, 1, 1); % Parte reale
semilogx(w, real_R1, 'b', 'DisplayName', 'Re(S^N_{R1})');
hold on;
semilogx(w, real_R2, 'r', 'DisplayName', 'Re(S^N_{R2})');
semilogx(w, real_R3, 'g', 'DisplayName', 'Re(S^N_{R3})');
semilogx(w, real_R4, 'm', 'DisplayName', 'Re(S^N_{R4})');
semilogx(w, real_C1, 'y', 'DisplayName', 'Re(S^N_{C1})');
semilogx(w, real_C2, 'k', 'DisplayName', 'Re(S^N_{C2})');
grid on;
xlabel('Frequenza (rad/s)');
ylabel('Parte Reale');
title(' Sensibilità rispetto a ogni parametro del Tow Thomas');
legend('show');

subplot(2, 1, 2); % Parte immaginaria
semilogx(w, imag_R1, 'b', 'DisplayName', 'Im(S^N_{R1})');
hold on;
semilogx(w, imag_R2, 'r', 'DisplayName', 'Im(S^N_{R2})');
semilogx(w, imag_R3, 'g', 'DisplayName', 'Im(S^N_{R3})');
semilogx(w, imag_R4, 'm', 'DisplayName', 'Im(S^N_{R4})');
semilogx(w, imag_C1, 'y', 'DisplayName', 'Im(S^N_{C1})');
semilogx(w, imag_C2, 'k', 'DisplayName', 'Im(S^N_{C2})');
grid on;
xlabel('Frequenza (rad/s)');
ylabel('Parte Immaginaria');

legend('show');
