clear
close all
clc

valori_resistenze = [
    1e3, 1.2e3, 1.5e3, 1.8e3, 2.2e3, 2.7e3, 3.3e3, 3.9e3, 4.7e3, 5.6e3, 6.8e3, 8.2e3, ...
    10e3, 12e3, 15e3, 18e3, 22e3, 27e3, 33e3, 39e3, 47e3, 56e3, 68e3, 82e3, ...
    100e3, 120e3, 150e3, 180e3, 220e3, 270e3, 330e3, 390e3, 470e3, 560e3, 680e3, 820e3, ...
    ];
valori_condensatori = [
    1e-9, 1.2e-9, 1.5e-9, 1.8e-9, 2.2e-9, 2.7e-9, 3.3e-9, 3.9e-9, 4.7e-9, 5.6e-9, 6.8e-9, 8.2e-9, ...
    10e-9, 12e-9, 15e-9, 18e-9, 22e-9, 27e-9, 33e-9, 39e-9, 47e-9, 56e-9, 68e-9, 82e-9, ...
    100e-9, 120e-9, 150e-9, 180e-9, 220e-9, 270e-9, 330e-9, 390e-9, 470e-9, 560e-9, 680e-9, 820e-9, ...
    
    ];

load('risultati.mat')


%% TOW THOMAS FILTRO 1

w_margine_errore = 0.005 * w1;
Q_errore_margine = 0.005 * Q1;

risultati_tow_thomas = [];

%R3 = R4 = R Faccio si che H01 sia uguale a 1

for R2 = valori_resistenze
    for R = valori_resistenze
        for C1 = valori_condensatori
            for C2 = valori_condensatori
                w_tow_thomas = 1/sqrt(R2*R*C1*C2);
                if abs(w_tow_thomas - w1) <= w_margine_errore
                    for R1 = valori_resistenze
                        Q_inv = 1/R1 * sqrt((R*R2*C2)/C1);
                        Q_tow_thomas = 1/Q_inv;
                        if abs(Q_tow_thomas - Q1) <= Q_errore_margine
                            risultati_tow_thomas = [risultati_tow_thomas; ...
                                R1, R2, R, C1, C2, ...
                                w_tow_thomas, Q_tow_thomas, H01];
                            
                        end
                        %%%
                    end
                end
                %%%
            end
        end
    end
end

% Stampa

fprintf('Risultati del filtro TOW-THOMAS:\n');
fprintf('Risultati ideali                     %g       %g      %g \n', w1, Q1, H01);
fprintf('-------------------------------------------------------------------------\n');

fprintf('%6s %6s %6s %10s %10s %10s %10s %10s\n', 'R1(Ohm)', 'R2(Ohm)', 'R(Ohm)', 'C1(F)', 'C2(F)', 'w(rad/s)', 'Q', 'H01');

for i = 1:size(risultati_tow_thomas, 1)
    fprintf('%6g %6g %6g %10g %10g %10.4f %10.4f %10.4f\n', ...
        risultati_tow_thomas(i, 1), ...
        risultati_tow_thomas(i, 2), ...
        risultati_tow_thomas(i, 3), ...
        risultati_tow_thomas(i, 4), ...
        risultati_tow_thomas(i, 5), ...
        risultati_tow_thomas(i, 6), ...
        risultati_tow_thomas(i, 7), ...
        risultati_tow_thomas(i, 8));
end

fprintf('numero di risultati possibili tt %g\n', i);

%% STATE VARIABLE FILTRO 2

w_margine_errore = 0.001 * w2;
Q_margine_errore = 0.001 * Q2;
K_margine_errore = 0.05 * H02;

risultati_state_variable = [];

% R1=R2 = R C1=C2=C

for R = valori_resistenze
    for C = valori_condensatori
        for R5 = valori_resistenze
            for R6 = valori_resistenze
                w_state_variable = sqrt(R6/R5) / (R*C);
                
                if abs(w_state_variable - w2) <= w_margine_errore
                    for R3 = valori_resistenze
                        for R4 = valori_resistenze
                            Q_inv = ((1 + (R6/R5)) / (1 + (R4/R3))) * sqrt(R5/R6);
                            Q_state_variable = 1/Q_inv;
                            K_state_variable = ((1 + (R6/R5)) / (1 + (R3/R4)));
                            if abs(Q_state_variable - Q2) <= Q_margine_errore
                                if abs(K_state_variable - H02) <= K_margine_errore
                                    risultati_state_variable = [risultati_state_variable; ...
                                        R, C, R3, R4, R5, R6...
                                        w_state_variable, Q_state_variable, K_state_variable];
                                    %%%
                                end
                            end
                            %%%
                        end
                    end
                end
                %%%
            end
        end
    end
end

%Stampa
fprintf('Risultati del filtro STATE_VARIABLE:\n');
fprintf('Risultati ideali                     %g       %g      %g \n', w2, Q2, H02);
fprintf('-------------------------------------------------------------------------\n');

fprintf('%6s %10s %6s %6s %6s %6s %10s %10s %10s\n', 'R(Ohm)', 'C(F)', 'R3(Ohm)', 'R4(Ohm)', 'R5(Ohm)', 'R6(Ohm)', 'w(rad/s)', 'Q', 'H02');

for i = 1:size(risultati_state_variable, 1)
    fprintf('%6g %10g %6g %6g %6g %6g %10.4f %10.4f %10.4f\n', ...
        risultati_state_variable(i, 1), ...
        risultati_state_variable(i, 2), ...
        risultati_state_variable(i, 3), ...
        risultati_state_variable(i, 4), ...
        risultati_state_variable(i, 5), ...
        risultati_state_variable(i, 6), ...
        risultati_state_variable(i, 7), ...
        risultati_state_variable(i, 8), ...
        risultati_state_variable(i, 9));
end

fprintf('numero di risultati possibili sv %g\n', i);

%% SALLEN KEY LOW PASS FILTRO 3
% Desiderato

% Margine di errore
w_margine_errore = 0.008 * w3; % % di margine di errore di w
Q_margine_errore = 0.008 * Q3; % % di margine di errore di Q


risultati_sallen_key = [];
% Si usa disegno 2 della bibliografia

for C2 = valori_condensatori
    for C4 = valori_condensatori
        m = C4/C2;
       
        if m <= 1/(4*Q3*Q3)
            for R1 = valori_resistenze
                for R3 = valori_resistenze
                    n = R3/R1;
                    w_sallen_key = 1 / (sqrt(n*m)*(R1*C2));
                    Q_inv = (n+1) * sqrt(m/n);
                    Q_sallen_key = 1/Q_inv;
                    
                    if abs(w_sallen_key - w3) <= w_margine_errore
                        if abs(Q_sallen_key - Q3) <= Q_margine_errore
                            risultati_sallen_key = [risultati_sallen_key; ...
                                R1, R3, C2, C4, ...
                                w_sallen_key, Q_sallen_key, H03];
                        end
                    end
                    %%%
                end
            end
        end
        %%%
    end
end

% Stampa

fprintf('Risultati del filtro Sallen-Key:\n');
fprintf('Risultati ideali                     %g       %g      %g \n', w3, Q3 , H03);
fprintf('-------------------------------------------------------------------------\n');

fprintf('%6s %6s %10s %10s %10s %10s %10s\n', 'R1(Ohm)', 'R3(Ohm)', 'C2(F)', 'C4(F)', 'w(rad/s)', 'Q', 'H03');

for i = 1:size(risultati_sallen_key, 1)
    fprintf('%6g %6g %10g %10g %10.4f %10.4f %10.4f\n', ...
        risultati_sallen_key(i, 1), ...
        risultati_sallen_key(i, 2), ...
        risultati_sallen_key(i, 3), ...
        risultati_sallen_key(i, 4), ...
        risultati_sallen_key(i, 5), ...
        risultati_sallen_key(i, 6), ...
        risultati_sallen_key(i, 7));
end

fprintf('numero di risultati possibili sk %g\n', i);



%% IGSA FILTRO 4

w_margine_errore = 0.004 * w4;
Q_margine_errore = 0.005 * Q4;
K_margine_errore = 0.01 * H04;

risultati_igsa = [];

for C1 = valori_condensatori
    for C2 = valori_condensatori
        K_igsa = C1/C2;
        
        if abs(K_igsa - H04) <= K_margine_errore
            for C3 = valori_condensatori
                for R5 = valori_resistenze
                    for R6 = valori_resistenze
                        w_igsa = 1/ sqrt(R5*R6*C2*C3);
                        Q_inv = sqrt(R5/R6) * ((C1 / sqrt(C3*C2)) + sqrt(C3/C2) + sqrt(C2/C3));
                        Q_igsa = 1/Q_inv;
                        
                        if abs(w_igsa - w4) <= w_margine_errore
                            if abs(Q_igsa - Q4) <= Q_margine_errore
                                risultati_igsa = [risultati_igsa; ...
                                    C1, C2, C3, R5, R6...
                                    w_igsa, Q_igsa, K_igsa];
                                
                                %%%
                            end
                        end
                        %%%
                    end
                end
            end
        end
        %%%
    end
end

%Stampa
fprintf('Risultati del filtro INFINTE GAIN SINGLE AMPLIFIER: \n');
fprintf('Risultati ideali                     %g       %g      %g \n', w4, Q4, H04);
fprintf('------------------------------------------------------------------------- \n');

fprintf('%10s %10s %10s %6s %6s %10s %10s %10s \n', 'C1(F)', 'C2(F)', 'C3(F)', 'R5(Ohm)', 'R6(Ohm)', 'w(rad/s)', 'Q', 'H04');

for i = 1:size(risultati_igsa, 1)
    fprintf('%10g %10g %10g %6g %6g %10.4f %10.4f %10.4f \n', ...
        risultati_igsa(i, 1), ...
        risultati_igsa(i, 2), ...
        risultati_igsa(i, 3), ...
        risultati_igsa(i, 4), ...
        risultati_igsa(i, 5), ...
        risultati_igsa(i, 6), ...
        risultati_igsa(i, 7), ...
        risultati_igsa(i, 8));
end

fprintf('numero di risultati possibili igsa %g \n', i);
