clear
close all
clc
syms s f;
%%
% Si dà f desiderata e ordine del filtro Butterworth
n = 4;
fr1 = 20; % Hz
fr2 = 20000; % Hz

f0b = fr2 - fr1;
w0b = 2 * pi * f0b;

wr1 = 2 * pi * fr1;
wr2 = 2 * pi * fr2;
wr = sqrt(wr1*wr2);

jw = 1i * 2 * pi * f;

[z, p, k] = buttap(n); % filtro di ordine n 

[num, den] = zp2tf(z, p, k);

numsym = poly2sym(num, s);
densym = poly2sym(den, s);

ftrans = numsym/densym;


denomb_ftrans = vpa(subs(ftrans, s, s/w0b));% passaggio alla f per band pass

passa_banda = vpa(subs(denomb_ftrans, s, s + wr^2/s)); % trasformazione a passa banda

simplify(passa_banda);

[pb_num, pb_den] = numden(passa_banda);% estrazione del numeratore e del denominatore

%%
pb_num = sym2poly(pb_num);
pb_den = sym2poly(pb_den);
 coef_max_den = pb_den(1);
%
pb_num = pb_num / coef_max_den;
pb_den = pb_den / coef_max_den;
Hbanda = tf(pb_num, pb_den)

pden = poly2sym(pb_den'); 
pnum = poly2sym(pb_num');

Fdenpb = factor(pden, 'FactorMode', 'real');  
Fnumpb = factor(pnum, 'FactorMode', 'real');

% Qui mi fermo per vedere la struttura della fattorizzazione
% e sapere come costruire H1 e H2
%%
% Si deve verificare l'ordine di grandezza della fattorizzazione
% per assicurarsi dopo una divisione in due funzioni di trasferimento
% così (H1*H2*H3*H4) = HBANDA
Fden1pb = sym2poly(Fdenpb(1));% passa bassi, Q grande
Fden2pb = sym2poly(Fdenpb(2));% passa alti, Q grande
Fden3pb = sym2poly(Fdenpb(3));% passa bassi, Q piccolo
Fden4pb = sym2poly(Fdenpb(4));% passa alti, Q piccolo
%%
Fnum1pb = Fden1pb(3);
Fnum2pb = sqrt(sym2poly(Fnumpb(1)))*sym2poly(Fnumpb(2)*Fnumpb(3))/Fden1pb(3);
Fnum3pb = Fden3pb(3); 
Fnum4pb = sqrt(sym2poly(Fnumpb(1)))*sym2poly(Fnumpb(4)*Fnumpb(5))/Fden3pb(3);

H1 = tf(Fnum1pb, Fden1pb)
H2 = tf(Fnum2pb, Fden2pb)
H3 = tf(Fnum3pb, Fden3pb)
H4 = tf(Fnum4pb, Fden4pb)
H = H1*H2*H3*H4

%%
figure()
bode(H)
hold on
bode(H1)
bode(H2)
bode(H3)
bode(H4)
grid on
legend('show')

figure()
grid on
bode(H)
hold on
bode(Hbanda)
legend('show')

figure()
step(H)
grid on
legend('show')

figure()
impulse(H)
grid on
legend('show')
%% Calcolo di Q w e H0
% H1 = tf(Fnum1pb, Fden1pb)passa bassi, Q grande
w1 = sqrt(Fden1pb(3));
H01 = Fnum1pb / Fden1pb(3);
Q1 = w1/Fden1pb(2);

% H2 = tf(Fnum2pb, Fden2pb)passa alti, Q grande
w2 = sqrt(Fden2pb(3));
H02 = Fnum2pb(1);
Q2 = w2 / Fden2pb(2);

% H3 = tf(Fnum3pb, Fden3pb)passa bassi, Q piccolo
w3 = sqrt(Fden3pb(3));
H03 = Fnum3pb / Fden3pb(3);
Q3 = w3/Fden3pb(2);

% H4 = tf(Fnum4pb, Fden4pb)passa alti, Q piccolo
w4 = sqrt(Fden4pb(3));
H04 = Fnum4pb(1);
Q4 = w4 / Fden4pb(2);

fprintf('w1 = %.4f, H01 = %.4f, Q1 = %.4f\n', w1, H01, Q1);
fprintf('w2 = %.4f, H02 = %.4f, Q2 = %.4f\n', w2, H02, Q2);
fprintf('w3 = %.4f, H03 = %.4f, Q3 = %.4f\n', w3, H03, Q3);
fprintf('w4 = %.4f, H04 = %.4f, Q4 = %.4f\n', w4, H04, Q4);

% Salvare i risultati in un file .mat
save('risultati.mat','w1', 'H01', 'Q1', 'w2', 'H02', 'Q2','w3', 'H03', 'Q3','w4', 'H04', 'Q4');
save('dennum.mat','Fnum1pb', 'Fden1pb', 'Fnum2pb', 'Fden2pb', 'Fnum3pb', 'Fden3pb','Fnum4pb', 'Fden4pb');