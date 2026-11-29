clear
close all
clc


%% SALLEN KEY
% Definire i valori dei componenti
R1 = 2700;  % Ohm
R3 = 3900;  % Ohm
C2 = 2.7e-09;  % Farad
C4 = 2.2e-09;  % Farad
K = 1; % Unità

% Definire i coefficienti del numeratore e del denominatore
num_coeffs = K / (R1 * R3 * C2 * C4);
den_coeffs = [1, 1/(R3*C4) + 1/(R1*C2) + 1/(R3*C2) - K/(R3*C4), 1/(R1*R3*C2*C4)];

% Creare la funzione di trasferimento N(s) con i coefficienti specificati
N_s_tf = tf(num_coeffs, den_coeffs)

% Caricare i dati dal file MAT
load('dennum.mat', 'Fnum3pb', 'Fden3pb')

% Creare la funzione di trasferimento H3
H3 = tf(Fnum3pb, Fden3pb)

% Creare il grafico di Bode
figure;
bode(N_s_tf, H3);
grid on;
title('Grafico di Bode di H3 ideale vs. reale');
legend('H3 ideale', 'H3 reale');



%% IGSA

R5 = 15000;  % Ohm
R6 = 270000;  % Ohm
C1 = 4.7e-07;  % Farad
C2 = 4.7e-07;  % Farad
C3 = 3.3e-08;  % Farad


num_coeffs = [-C1 / C2, 0, 0];
den_coeffs = [1, (1/R6) * (C1/(C2*C3) + 1/C2 + 1/C3), 1/(R5*R6*C2*C3)];

% Creare la funzione di trasferimento N(s) con i coefficienti specificati
N_s_tf = tf(num_coeffs, den_coeffs)

% Caricare i dati dal file MAT
load('dennum.mat', 'Fnum4pb', 'Fden4pb');

% Creare la funzione di trasferimento H4
H4 = tf(Fnum4pb, Fden4pb)

% Creare il grafico di Bode
figure;
bode(N_s_tf, H4);
grid on;
title('Grafico di Bode di H4 ideale vs. reale');
legend('H4 ideale', 'H4 reale');

%% State Variable

R1 = 2200;  % Ohm
R2 = 2200;  % Ohm
R3 = 3300 ;  % Ohm
R4 = 68000;  % Ohm
R5 = 270000;  % Ohm
R6 = 1000;  % Ohm
C1 = 2.2e-07 ;  % Farad
C2 = 2.2e-07 ;  % Farad
num_coeffs = [(1 + R6/R5) / (1 + R3/R4), 0, 0];
den_coeffs = [1, 1/(R1*C1) * (1 + R6/R5) / (1 + R4/R3), (R6/R5) / (R1*R2*C1*C2)];

% Creare la funzione di trasferimento N(s) con i coefficienti specificati
N_s_tf = tf(num_coeffs, den_coeffs)

% Caricare i dati dal file MAT
load('dennum.mat', 'Fnum2pb', 'Fden2pb');

% Creare la funzione di trasferimento H2
H2 = tf(Fnum2pb, Fden2pb)

% Creare il grafico di Bode
figure;
bode(N_s_tf, H2);
grid on;
title('Grafico di Bode di H2 ideale vs. reale');
legend('H2 ideale', 'H2 reale');

%% TOW THOMAS

R1=  2200  ;  % Ohm
R2= 1500;  % Ohm
R3= 2700;  % Ohm
R4= 2700;  % Ohm
C1= 4.7e-09;  % Farad
C2= 3.3e-09;  % Farad

num_coeffs = 1 / (R2 * R4 * C1 * C2);
den_coeffs = [1, 1 / (R1 * C1), 1 / (R2 * R3 * C1 * C2)];

% Creare la funzione di trasferimento N(s) con i coefficienti specificati
N_s_tf = tf(num_coeffs, den_coeffs)

% Caricare i dati dal file MAT
load('dennum.mat', 'Fnum1pb', 'Fden1pb');

% Creare la funzione di trasferimento H1
H1 = tf(Fnum1pb, Fden1pb)

% Creare il grafico di Bode
figure;
bode(N_s_tf, H1);
grid on;
title('Grafico di Bode di H1 ideale vs. reale');
legend('H1 ideale', 'H1 reale');
