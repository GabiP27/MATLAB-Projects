close all; clc; clear all;

% Dades experimentals: T (ºC) (01 = 0,1 gram; 02 = 0,2 gram; 03 = 0,3 gram; 04 = 0,4 gram) 
T1 = 20.4;
A_01_1 = [1.314, 1.299, 1.250, 1.248, 1.244, 1.204, 1.188, 1.190, 1.190, 1.145, 1.140, 1.128];
A_02_1 = [1.300, 1.263, 1.230, 1.196, 1.199, 1.146, 1.138, 1.112, 1.124, 1.091, 1.080, 1.088];
A_03_1 = [1.285, 1.233, 1.172, 1.165, 1.124, 1.096, 1.073, 1.043, 1.037, 1.002, 0.992, 0.973];
A_04_1 = [1.243, 1.192, 1.141, 1.075, 1.048, 0.988, 0.964, 0.935, 0.911, 0.883, 0.865, 0.836];

T2 = 35;
A_01_2 = [1.208, 1.246, 1.248, 1.244, 1.211, 1.191, 1.203, 1.164, 1.157, 1.152, 1.131, 1.145];
A_02_2 = [1.127, 1.259, 1.247, 1.239, 1.214, 1.185, 1.148, 1.125, 1.111, 1.096, 1.096, 1.047];
A_03_2 = [1.245, 1.179, 1.151, 1.117, 1.089, 1.082, 1.031, 1.007, 0.967, 0.954, 0.951, 0.936];
A_04_2 = [1.218, 1.167, 1.167, 1.133, 1.060, 1.041, 1.012, 0.951, 0.922, 0.916, 1.005, 0.968];

T3 = 45;
A_01_3 = [1.226, 1.244, 1.202, 1.192, 1.225, 1.224, 1.261, 1.139, 1.147, 1.123, 1.141, 1.095];
A_02_3 = [1.233, 1.152, 1.114, 1.132, 1.145, 1.059, 1.029, 1.009, 0.980, 0.974, 0.957, 0.940];
A_03_3 = [1.222, 1.176, 1.116, 1.120, 1.181, 1.162, 1.027, 1.012, 0.988, 0.974, 0.966, 0.954];
A_04_3 = [1.149, 1.076, 1.025, 1.033, 0.989, 0.957, 0.856, 0.835, 0.805, 0.797, 0.758, 0.731];

A_T1 = [A_01_1, A_02_1, A_03_1, A_04_1];
A_T2 = [A_01_2, A_02_2, A_03_2, A_04_2];
A_T3 = [A_01_3, A_02_3, A_03_3, A_04_3];

m = [0.1, 0.2, 0.3, 0.4]; % masses carbó activat (g)

% Temps de cada presa de dades
t_1 = 10:10:10*(length(A_01_1)); % cada 10 min
t_2 = 8:8:8*(length(A_01_2)); % cada 8 min
t_3 = 6:6:6*(length(A_01_3)); % cada 6 minuts 

% Gràfiques absorbància
figure (1);
plot(t_1, A_01_1, '-o'); hold on;
plot(t_1, A_02_1, '-s');
plot(t_1, A_03_1, '-^');
plot(t_1, A_04_1, '-d');
xlabel('Temps (minuts)');
ylabel('Absorbància');
title('Absorbància vs Temps a 20,4°C');
legend('0,1 g', '0,2 g', '0,3 g', '0,4 g');
grid on;

figure(2);
plot(t_2, A_01_2, '-o'); hold on;
plot(t_2, A_02_2, '-s');
plot(t_2, A_03_2, '-^');
plot(t_2, A_04_2, '-d');
xlabel('Temps (minuts)');
ylabel('Absorbància');
title('Absorbància vs Temps a 35°C');
legend('0,1 g', '0,2 g', '0,3 g', '0,4 g');
grid on;

figure(3);
plot(t_3, A_01_3, '-o'); hold on;
plot(t_3, A_02_3, '-s');
plot(t_3, A_03_3, '-^');
plot(t_3, A_04_3, '-d');
xlabel('Temps (minuts)');
ylabel('Absorbància');
title('Absorbància vs Temps a 45°C');
legend('0,1 g', '0,2 g', '0,3 g', '0,4 g');
grid on;

% Calibratge espectrofotòmetre 2 (Absorbància a 620 nm i concentracions a mg/L)
C_cal = [0, 10, 20, 40, 60, 80, 100];
A1_cal = [0, 0.125, 0.286, 0.806, 1.09, 1.544, 1.845];
A2_cal = [0, 0.114, 0.301, 0.831, 1.095, 1.547, 1.839];
A3_cal = [0, 0.124, 0.3, 0.823, 1.09, 1.547, 1.864];

A_m = mean([A1_cal; A2_cal; A3_cal]); % mitjana calibracions
c = polyfit(C_cal, A_m, 1); % regressió lineal
figure(4);
plot(C_cal, A_m, 'ko'); hold on;
plot(C_cal, polyval(c, C_cal), 'r-');
xlabel('Concentració (ppm)');
ylabel('Absorbància');
title('Corba de Calibratge');
legend('Dades', 'Recta de calibratge');
grid on;

% Conversió (X = 1 - (Ai / A0))
for i = 1:length(A_01_1)
    X_01_1(i) = 1 - (A_01_1(i) / A_01_1(1));
    X_02_1(i) = 1 - (A_02_1(i) / A_02_1(1));
    X_03_1(i) = 1 - (A_03_1(i) / A_03_1(1));
    X_04_1(i) = 1 - (A_04_1(i) / A_04_1(1));

    X_01_2(i) = 1 - (A_01_2(i) / A_01_2(1));
    X_02_2(i) = 1 - (A_02_2(i) / A_02_2(1));
    X_03_2(i) = 1 - (A_03_2(i) / A_03_2(1));
    X_04_2(i) = 1 - (A_04_2(i) / A_04_2(1));

    X_01_3(i) = 1 - (A_01_3(i) / A_01_3(1));
    X_02_3(i) = 1 - (A_02_3(i) / A_02_3(1));
    X_03_3(i) = 1 - (A_03_3(i) / A_03_3(1));
    X_04_3(i) = 1 - (A_04_3(i) / A_04_3(1));
end

% Gràfiques conversió
figure(5);
subplot(2,2,1);
plot(t_1, X_01_1, 'm'); hold on;
plot(t_1, X_02_1, 'r');
plot(t_1, X_03_1, 'b');
plot(t_1, X_04_1, 'g');
xlabel('Temps (minuts)');
ylabel('Conversió (X)');
title('Conversió vs Temps a 20,4°C');
legend('0,1 g', '0,2 g', '0,3 g', '0,4 g');
grid on;

subplot(2,2,2);
plot(t_2, X_01_2, 'm'); hold on;
plot(t_2, X_02_2, 'r');
plot(t_2, X_03_2, 'b');
plot(t_2, X_04_2, 'g');
xlabel('Temps (minuts)');
ylabel('Conversió (X)');
title('Conversió vs Temps a 35°C');
legend('0,1 g', '0,2 g', '0,3 g', '0,4 g');
grid on;

subplot(2,2,3);
plot(t_3, X_01_3, 'm'); hold on;
plot(t_3, X_02_3, 'r');
plot(t_3, X_03_3, 'b');
plot(t_3, X_04_3, 'g');
xlabel('Temps (minuts)');
ylabel('Conversió (X)');
title('Conversió vs Temps a 45°C');
legend('0,1 g', '0,2 g', '0,3 g', '0,4 g');
grid on;

% Concentració C(i) = Cs_0 * (1 - X)
C0 = 100; % concentració inicial (ppm = mg/L)
V = 0.25; % volum (L)

for i = 1:length(X_01_1)
    C_01_1(i) = C0 * (1 - X_01_1(i)); 
    C_02_1(i) = C0 * (1 - X_02_1(i));
    C_03_1(i) = C0 * (1 - X_03_1(i)); 
    C_04_1(i) = C0 * (1 - X_04_1(i));  
    
    C_01_2(i) = C0 * (1 - X_01_2(i)); 
    C_02_2(i) = C0 * (1 - X_02_2(i));  
    C_03_2(i) = C0 * (1 - X_03_2(i)); 
    C_04_2(i) = C0 * (1 - X_04_2(i));
    
    C_01_3(i) = C0 * (1 - X_01_3(i));
    C_02_3(i) = C0 * (1 - X_02_3(i)); 
    C_03_3(i) = C0 * (1 - X_03_3(i));
    C_04_3(i) = C0 * (1 - X_04_3(i)); 
end

% Gràfiques concentració
figure(6);
subplot(2,2,1);
plot(t_1, C_01_1, 'm'); hold on;
plot(t_1, C_02_1, 'r');
plot(t_1, C_03_1, 'b');
plot(t_1, C_04_1, 'g');
xlabel('Temps (minuts)');
ylabel('Concentració (mg/L)');
title('Concentració vs Temps a 20,4°C');
legend('0,1 g', '0,2 g', '0,3 g', '0,4 g');
grid on;

subplot(2,2,2);
plot(t_2, C_01_2, 'm'); hold on;
plot(t_2, C_02_2, 'r');
plot(t_2, C_03_2, 'b');
plot(t_2, C_04_2, 'g');
xlabel('Temps (minuts)');
ylabel('Concentració (mg/L)');
title('Concentració vs Temps a 35°C');
legend('0,1 g', '0,2 g', '0,3 g', '0,4 g');
grid on;

subplot(2,2,3);
plot(t_3, C_01_3, 'm'); hold on;
plot(t_3, C_02_3, 'r');
plot(t_3, C_03_3, 'b');
plot(t_3, C_04_3, 'g');
xlabel('Temps (minuts)');
ylabel('Concentració (mg/L)');
title('Concentració vs Temps a 45°C');
legend('0,1 g', '0,2 g', '0,3 g', '0,4 g');
grid on;

% Concentració en equilibri
Ce_1 = C_01_1(end); Ce_2 = C_02_1(end); Ce_3 = C_03_1(end); Ce_4 = C_04_1(end);
Ce_5 = C_01_2(end); Ce_6 = C_02_2(end); Ce_7 = C_03_2(end); Ce_8 = C_04_2(end);
Ce_9 = C_01_3(end); Ce_10 = C_02_3(end); Ce_11 = C_03_3(end); Ce_12 = C_04_3(end);

% Capacitat d'adsorció (mg/g) (qe = (C0 - Ce) * V / m)
qe_1 = (C_01_1(1) - Ce_1) * V / m(1);
qe_2 = (C_02_1(1) - Ce_2) * V / m(2);
qe_3 = (C_03_1(1) - Ce_3) * V / m(3);
qe_4 = (C_04_1(1) - Ce_4) * V / m(4);

qe_5 = (C_01_2(1) - Ce_5) * V / m(1);
qe_6 = (C_02_2(1) - Ce_6) * V / m(2);
qe_7 = (C_03_2(1) - Ce_7) * V / m(3);
qe_8 = (C_04_2(1) - Ce_8) * V / m(4);

qe_9 = (C_01_3(1) - Ce_9) * V / m(1);
qe_10 = (C_02_3(1) - Ce_10) * V / m(2);
qe_11 = (C_03_3(1) - Ce_11) * V / m(3);
qe_12 = (C_04_3(1) - Ce_12) * V / m(4);

% Agrupat per cada temperatura
Ce_01 = [Ce_1, Ce_2, Ce_3, Ce_4];
Ce_02 = [Ce_5, Ce_6, Ce_7, Ce_8];
Ce_03 = [Ce_9, Ce_10, Ce_11, Ce_12];

qe_01 = [qe_1, qe_2, qe_3, qe_4];
qe_02 = [qe_5, qe_6, qe_7, qe_8];
qe_03 = [qe_9, qe_10, qe_11, qe_12];

% Ajust lineal isoterma de Langmuir (Ce/qe = 1/(Qmax * KL) + Ce/Qmax)
% 20,4ºC
Lang_x_01 = Ce_01;
Lang_y_01 = Ce_01./ qe_01;
Lang_01 = polyfit(Lang_x_01, Lang_y_01, 1); % ajust lineal Ce vs Ce / qe
Qmax_01 = 1 / Lang_01(1); % capacitat maxima adsorcio
KL_01 = Lang_01(2) * Qmax_01; % constant langmuir
y_pred_l_01 = polyval(Lang_01, Lang_x_01);
La_res_01 = sum((Lang_y_01 - y_pred_l_01).^2);
La_tot_01 = sum((Lang_y_01 - mean(Lang_y_01)).^2);
R2_Lang_01 = 1 - (La_res_01 / La_tot_01);

% 35ºC
Lang_x_02 = Ce_02;
Lang_y_02 = Ce_02./ qe_02;
Lang_02 = polyfit(Lang_x_02, Lang_y_02, 1);
Qmax_02 = 1 / Lang_02(1); 
KL_02 = Lang_02(2) * Qmax_02; 
y_pred_l_02 = polyval(Lang_02, Lang_x_02);
La_res_02 = sum((Lang_y_02 - y_pred_l_02).^2);
La_tot_02 = sum((Lang_y_02 - mean(Lang_y_02)).^2);
R2_Lang_02 = 1 - (La_res_02 / La_tot_02);

% 45ºC
Lang_x_03 = Ce_03;
Lang_y_03 = Ce_03./ qe_03; 
Lang_03 = polyfit(Lang_x_03, Lang_y_03, 1);
Qmax_03 = 1 / Lang_03(1); 
KL_03 = Lang_03(2) * Qmax_03;
y_pred_l_03 = polyval(Lang_03, Lang_x_03);
La_res_03 = sum((Lang_y_03 - y_pred_l_03).^2);
La_tot_03 = sum((Lang_y_03 - mean(Lang_y_03)).^2);
R2_Lang_03 = 1 - (La_res_03 / La_tot_03);

% Ajust isoterma de Freundlich (log(qe) = log(KF) + (1/n)*log(Ce))
% 20,4ºC
Freund_x_01 = log(Ce_01);
Freund_y_01 = log(qe_01);
Freund_01 = polyfit(Freund_x_01, Freund_y_01, 1); % ajust lineal de log(qe) vs log(Ce)
KF_01 = exp(Freund_01(2)); % constant freundlich
n_01 = 1 / Freund_01(1); % factor freundlich
y_pred_f_01 = polyval(Freund_01, Freund_x_01);
Fr_res_01 = sum((Freund_y_01 - y_pred_f_01).^2);
Fr_tot_01 = sum((Freund_y_01 - mean(Freund_y_01)).^2);
R2_Freund_01 = 1 - (Fr_res_01 / Fr_tot_01);

% 35ºC
Freund_x_02 = log(Ce_02);
Freund_y_02 = log(qe_02);
Freund_02 = polyfit(Freund_x_02, Freund_y_02, 1); 
KF_02 = exp(Freund_02(2)); 
n_02 = 1 / Freund_02(1);
y_pred_f_02 = polyval(Freund_02, Freund_x_02);
Fr_res_02 = sum((Freund_y_02 - y_pred_f_02).^2);
Fr_tot_02 = sum((Freund_y_02 - mean(Freund_y_02)).^2);
R2_Freund_02 = 1 - (Fr_res_02 / Fr_tot_02);

% 45ºC
Freund_x_03 = log(Ce_03);
Freund_y_03 = log(qe_03);
Freund_03 = polyfit(Freund_x_03, Freund_y_03, 1); 
KF_03 = exp(Freund_03(2)); 
n_03 = 1 / Freund_03(1);
y_pred_f_03 = polyval(Freund_03, Freund_x_03);
Fr_res_03 = sum((Freund_y_03 - y_pred_f_03).^2);
Fr_tot_03 = sum((Freund_y_03 - mean(Freund_y_03)).^2);
R2_Freund_03 = 1 - (Fr_res_03 / Fr_tot_03);

figure(7);
subplot(1,2,1);
plot(Lang_x_01, Lang_y_01, 'bo', 'DisplayName', 'Dades experimentals'); hold on;
plot(Lang_x_01, y_pred_l_01, 'r-', 'DisplayName', 'Ajust Langmuir');
xlabel('Ce (mg/L)');
ylabel('Ce / qe (L/g)');
title('Isoterma de Langmuir a 20,4ºC');
legend;
grid on;

subplot(1,2,2);
plot(Freund_x_01, Freund_y_01, 'bo', 'DisplayName', 'Dades experimentals'); hold on;
plot(Freund_x_01, y_pred_f_01, 'r-', 'DisplayName', 'Ajust Freundlich');
xlabel('log(Ce)');
ylabel('log(qe)');
title('Isoterma de Freundlich a 20,4ºC');
legend;
grid on;

figure(12);
subplot(1,2,1);
plot(Lang_x_02, Lang_y_02, 'bo', 'DisplayName', 'Dades experimentals'); hold on;
plot(Lang_x_02, y_pred_l_02, 'r-', 'DisplayName', 'Ajust Langmuir');
xlabel('Ce (mg/L)');
ylabel('Ce / qe');
title('Isoterma de Langmuir a 35ºC');
legend;
grid on;

subplot(1,2,2);
plot(Freund_x_02, Freund_y_02, 'bo', 'DisplayName', 'Dades experimentals'); hold on;
plot(Freund_x_02, y_pred_f_02, 'r-', 'DisplayName', 'Ajust Freundlich');
xlabel('log(Ce)');
ylabel('log(qe)');
title('Isoterma de Freundlich a 35ºC');
legend;
grid on;

figure(13);
subplot(1,2,1);
plot(Lang_x_03, Lang_y_03, 'bo', 'DisplayName', 'Dades experimentals'); hold on;
plot(Lang_x_03, y_pred_l_03, 'r-', 'DisplayName', 'Ajust Langmuir');
xlabel('Ce (mg/L)');
ylabel('Ce / qe');
title('Isoterma de Langmuir a 45ºC');
legend;
grid on;

subplot(1,2,2);
plot(Freund_x_03, Freund_y_03, 'bo', 'DisplayName', 'Dades experimentals'); hold on;
plot(Freund_x_03, y_pred_f_03, 'r-', 'DisplayName', 'Ajust Freundlich');
xlabel('log(Ce)');
ylabel('log(qe)');
title('Isoterma de Freundlich a 45ºC');
legend;
grid on;

fprintf('\n=== RESULTATS A 20.4°C ===\n');
fprintf('Langmuir:\nQmax = %.4f mg/g\n KL = %.4f L/mg\n', Qmax_01, KL_01);
fprintf('y = %.4f x + %.4f\nR^2 = %.4f\n', Lang_01(1), Lang_01(2), R2_Lang_01);
fprintf('Freundlich:\nKF = %.4f mg/g (L/mg)^(1/n)\n n = %.4f\n', KF_01, n_01);
fprintf('y = %.4f x + %.4f\nR^2 = %.4f\n', Freund_01(1), Freund_01(2), R2_Freund_01);

fprintf('=== RESULTATS A 35°C ===\n')
fprintf('Langmuir:\nQmax = %.4f mg/g\n KL = %.4f L/mg\n', Qmax_02, KL_02);
fprintf('y = %.4f x + %.4f\nR^2 = %.4f\n', Lang_02(1), Lang_02(2), R2_Lang_02);
fprintf('Freundlich:\nKF = %.4f mg/g (L/mg)^(1/n)\n n = %.4f\n', KF_02, n_02);
fprintf('y = %.4f x + %.4f\nR^2 = %.4f\n', Freund_02(1), Freund_02(2), R2_Freund_02);

fprintf('=== RESULTATS A 45°C ===\n');
fprintf('Langmuir:\nQmax = %.4f mg/g\n KL = %.4f L/mg\n', Qmax_03, KL_03);
fprintf('y = %.4f x + %.4f\nR^2 = %.4f\n', Lang_03(1), Lang_03(2), R2_Lang_03);
fprintf('Freundlich:\nKF = %.4f mg/g (L/mg)^(1/n)\n n = %.4f\n', KF_03, n_03);
fprintf('y = %.4f x + %.4f\nR^2 = %.4f\n', Freund_03(1), Freund_03(2), R2_Freund_03);
