%% Columna de destilación
close all; clc; clear all
%% Valores a escoger (INPUTS)
F =  100; % Caudal molar entrada
X_Fa = 0.14; % Fracción molar agua en la entrada
xD = 0.99; % Pureza exacta deseada agua zona vapor
xR = 0.01; % Pureza mínima deseada agua zona líquido
% n = 4;
% P_bar_vec = linspace(1, 10, n); % Presión de operación
% P_bar_vec = [1.5, 3, 5];
P_bar_vec = linspace(1, 10, 100);
q = 1; % Condiciones entrada
%% CAMBIAR
% r_ref = 1.3; % Relación de reflujo, multiplica a rmin
r = 7;
tit = ['1,5 Bares', '3 Bares', '5 Bares'];
for i = 1:numel(P_bar_vec)
    P_bar =P_bar_vec(i);
%%
Teb_a  = 100; Teb_ac = 120; % Para poder dar un valor inicial a la iteración para el XY
P = P_bar*100000; % Pa
n = 1000; % Cantidad de puntos en el diagrama XY, + puntos --> mejor ajuste de las etapas al diagrama (INPUT) (mejor no cambiar :D)
X_a_Txy = linspace(0, 1, n);
options = optimset('Display','off', 'TolX', 1e-6);
% P en Pa y T en K
for j = 1:numel(X_a_Txy)
    X_a = X_a_Txy(j);
    X_ac = 1-X_a;
    T_initial = X_a*Teb_a + X_ac*Teb_ac + 273.15; % Valor inicial de l'ordre del valor real ( entre una Tb i l'altra )
    T_xy(j) = fzero(@(T) f_a(T, X_a, P), T_initial, options);
    gamm1 = gamm1_f(T_xy(j), X_a);
    Aa = 3.55959; Ba = 643.748; Ca = -198.043;
    P0a = 10.^(Aa-Ba./(T_xy(j)+Ca)).*100000; % Aigua
    % Càlcul fracciones molares vapor con Raoult modificada
    Y_me(j) = gamm1*X_a*P0a/P;
end
X1 = X_a_Txy; Y1 = Y_me;

%% Regresión del XY
p = polyfit(X1, Y1, 7);
% Nuestro XY
py = polyfit(Y1, X1, 7); % Conocer valores de X conociendo Y igual que p pero del revés
if q == 1
    X0 = X_Fa;
    Y0 = polyval(p, X0);
else
    % Buscar punto de pinch con recta q (recta de alimentacion) y XY del polyval
    m = q/(q-1); n_recta = -X_Fa/(q-1);
    % Resta de XY y Y alimentación para buscar raíces
    p_pinch = [p(1), p(2) , p(3), p(4), p(5), p(6), p(7) - m, p(end) - n_recta]; % Polinomio resultante de la resta del polyfit y de la recta de alimentación
    pinch_cero = roots(p_pinch);
    x_reales = real(pinch_cero(abs(imag(pinch_cero)) < 1e-6));
    x_reales = x_reales(x_reales >= 0 & x_reales <= 1);
    X0 = x_reales;
    Y0 = polyval(p, X0);
end
X_p = linspace(0, 1, n); % n es el número de puntos del XY

% fprintf('Punto pinch = (%f, %f)\n\n', X0, Y0)

Y1_fit = polyval(p, X_p);
Y_p = X_p; % graficar linea diagonal orientativa
rmin = (xD-Y0)/(Y0-X0);
% r = rmin*r_ref;

%% Cálculos
R = F*(1-X_Fa-X_Fa*(1-xD)/xD)/(1-xR-xR*(1-xD)/xD); % Expresión aislada de R
D = (F*X_Fa-R*xR)/xD; % Expresión aislada de D conociendo R
LD = r*D;
Vm = LD + D - (1-q)*F;
Lm = LD + q*F;

X_inters = (R/Vm*xR+1/(r+1)*xD)/(Lm/Vm-r/(r+1)); % Interseccion de q, rectif, esgot
p_esgot = [xR, X_inters];
p_rectif = [X_inters, xD];

y_al = y_alim(q, X_Fa, X_p);
% plot(X_p, y_al, 'k--'); hold on
y_rectif_p = y_rectif(r, p_rectif, xD);
X = xD; Y = xD;
ciclos_bucle = 0;
% fprintf('Agua vapor      Ácido acético vapor      Agua líquido      Ácido Acético líquido\n')
% fprintf('%9.2f %17.2f %21.2f %21.2f\n\n',D*xD, D*(1-xD), R*xR, R*(1-xR))

% fprintf('%s\n', repmat('-', 1, 50));
X_0 = [X_Fa, X_Fa]; Y_0 = [0, 1];
% figure(1)
% % plot(X_0, Y_0, 'b--'); hold on
% subplot(2,2,i)
% plot(X_p, Y1_fit, 'r', X_p, Y_p, 'k') % Linea diagonal + Regresión
% title(sprintf('P = %.1f bar', P_bar_vec(i))); hold on

xlabel('X'); ylabel('Y')
xlim([0,1]); ylim([0,1])
while X > X_inters
    Y_next = y_rectif(r, X, xD); % Y en la que línea vertical que toca con la línea de op. sup. (de la etapa que toque)
    X_p = X; 
    X = polyval(py, Y); % Buscar X del XY sabiendo Y que toca con XY
    X_pp = [X, X_p]; Y_p = [Y, Y]; % Intervalos para graficar líneas horizontales en cada etapa
    Y_qq = [Y, Y_next]; X_q = [X, X]; % Intervalo para graficar líneas verticales en cada etapa
    Y = Y_next;
    ciclos_bucle = ciclos_bucle + 1;
    % plot(xD, xD, 'ro'); hold on % Graficar valor inicial
    % plot(X_pp, Y_p, 'k', X_q, Y_qq, 'k'); hold on % Graficar las líneas de las etapas
    if ciclos_bucle > 400
        fprintf('\nEl método no converge en menos de 400 etapas\n')
        break
    end
end
plot(X_pp, Y, 'r-'); hold on
y_esgot_p = y_esgot(Lm, Vm, R, xR, p_esgot);
while X > xR
    Y_next = y_esgot(Lm, Vm, R, xR, X);
    X_next = (Y+R/Vm*xR)*Vm/Lm; % Calcular X de la línea de operación superior para la Y del XY calculada antes
    X_p = X;
    X = polyval(py, Y); % Calcular Y para X (linea vertical) del XY nuestro
    X_pp = [X, X_p]; Y_p = [Y, Y];
    Y_qq = [Y, Y_next]; X_q = [X, X];
    Y = Y_next;
    ciclos_bucle = ciclos_bucle + 1;
    % plot(X_pp, Y_p, 'k'); hold on
    % plot(X_q, Y_qq, 'k'); hold on
    if ciclos_bucle > 400
        fprintf('\nEl método no converge en menos de 400 etapas\n')
        break
    end
end
etapas_total(i) = (ciclos_bucle + 1 )/ 2 - 1;
end
figure(2)
plot(P_bar_vec, etapas_total, 'ro')
xlabel('P [bar]'); ylabel('etapas');
ylim([min(etapas_total), max(etapas_total)])
clearvars
%% reflujo
%% Valores a escoger (INPUTS)
F =  100; % Caudal molar entrada
X_Fa = 0.14; % Fracción molar agua en la entrada
xD = 0.99; % Pureza exacta deseada agua zona vapor
xR = 0.01; % Pureza mínima deseada agua zona líquido
P_bar = 3; % Presión de operación
q = 1; % Condiciones entrada
%% CAMBIAR
r_ref_vec = linspace(1.1,1.5,30); % Relación de reflujo, multiplica a rmin
for i = 1:numel(r_ref_vec)
    r_ref = r_ref_vec(i);
%%
Teb_a  = 100; Teb_ac = 120; % Para poder dar un valor inicial a la iteración para el XY
P = P_bar*100000; % Pa
n = 1000; % Cantidad de puntos en el diagrama XY, + puntos --> mejor ajuste de las etapas al diagrama (INPUT) (mejor no cambiar :D)
X_a_Txy = linspace(0, 1, n);
options = optimset('Display','off', 'TolX', 1e-6);
% P en Pa y T en K
for j = 1:numel(X_a_Txy)
    X_a = X_a_Txy(j);
    X_ac = 1-X_a;
    T_initial = X_a*Teb_a + X_ac*Teb_ac + 273.15; % Valor inicial de l'ordre del valor real ( entre una Tb i l'altra )
    T_xy(j) = fzero(@(T) f_a(T, X_a, P), T_initial, options);
    gamm1 = gamm1_f(T_xy(j), X_a);
    Aa = 3.55959; Ba = 643.748; Ca = -198.043;
    P0a = 10.^(Aa-Ba./(T_xy(j)+Ca)).*100000; % Aigua
    % Càlcul fracciones molares vapor con Raoult modificada
    Y_me(j) = gamm1*X_a*P0a/P;
end
X1 = X_a_Txy; Y1 = Y_me;

%% Regresión del XY
p = polyfit(X1, Y1, 7);
% Nuestro XY
py = polyfit(Y1, X1, 7); % Conocer valores de X conociendo Y igual que p pero del revés
if q == 1
    X0 = X_Fa;
    Y0 = polyval(p, X0);
else
    % Buscar punto de pinch con recta q (recta de alimentacion) y XY del polyval
    m = q/(q-1); n_recta = -X_Fa/(q-1);
    % Resta de XY y Y alimentación para buscar raíces
    p_pinch = [p(1), p(2) , p(3), p(4), p(5), p(6), p(7) - m, p(end) - n_recta]; % Polinomio resultante de la resta del polyfit y de la recta de alimentación
    pinch_cero = roots(p_pinch);
    x_reales = real(pinch_cero(abs(imag(pinch_cero)) < 1e-6));
    x_reales = x_reales(x_reales >= 0 & x_reales <= 1);
    X0 = x_reales;
    Y0 = polyval(p, X0);
end
X_p = linspace(0, 1, n); % n es el número de puntos del XY

% fprintf('Punto pinch = (%f, %f)\n\n', X0, Y0)

Y1_fit = polyval(p, X_p);
Y_p = X_p; % graficar linea diagonal orientativa
rmin = (xD-Y0)/(Y0-X0);
r = rmin*r_ref;

%% Cálculos
R = F*(1-X_Fa-X_Fa*(1-xD)/xD)/(1-xR-xR*(1-xD)/xD); % Expresión aislada de R
D = (F*X_Fa-R*xR)/xD; % Expresión aislada de D conociendo R
LD = r*D;
Vm = LD + D - (1-q)*F;
Lm = LD + q*F;

X_inters = (R/Vm*xR+1/(r+1)*xD)/(Lm/Vm-r/(r+1)); % Interseccion de q, rectif, esgot
p_esgot = [xR, X_inters];
p_rectif = [X_inters, xD];

y_al = y_alim(q, X_Fa, X_p);
% plot(X_p, y_al, 'k--'); hold on
y_rectif_p = y_rectif(r, p_rectif, xD);
X = xD; Y = xD;
ciclos_bucle = 0;
% fprintf('Agua vapor      Ácido acético vapor      Agua líquido      Ácido Acético líquido\n')
% fprintf('%9.2f %17.2f %21.2f %21.2f\n\n',D*xD, D*(1-xD), R*xR, R*(1-xR))

% fprintf('%s\n', repmat('-', 1, 50));
X_0 = [X_Fa, X_Fa]; Y_0 = [0, 1];
figure(1)
% plot(X_0, Y_0, 'b--'); hold on
% plot(X_p, Y1_fit, 'r', X_p, Y_p, 'k'); hold on % Linea diagonal + Regresión
while X > X_inters
    Y_next = y_rectif(r, X, xD); % Y en la que línea vertical que toca con la línea de op. sup. (de la etapa que toque)
    X_p = X; 
    X = polyval(py, Y); % Buscar X del XY sabiendo Y que toca con XY
    X_pp = [X, X_p]; Y_p = [Y, Y]; % Intervalos para graficar líneas horizontales en cada etapa
    Y_qq = [Y, Y_next]; X_q = [X, X]; % Intervalo para graficar líneas verticales en cada etapa
    Y = Y_next;
    ciclos_bucle = ciclos_bucle + 1;
    % plot(xD, xD, 'ro'); hold on % Graficar valor inicial
    % plot(X_pp, Y_p, 'k', X_q, Y_qq, 'k'); hold on % Graficar las líneas de las etapas
    if ciclos_bucle > 400
        fprintf('\nEl método no converge en menos de 400 etapas\n')
        break
    end
end
plot(X_pp, Y, 'r-'); hold on
y_esgot_p = y_esgot(Lm, Vm, R, xR, p_esgot);
while X > xR
    Y_next = y_esgot(Lm, Vm, R, xR, X);
    X_next = (Y+R/Vm*xR)*Vm/Lm; % Calcular X de la línea de operación superior para la Y del XY calculada antes
    X_p = X;
    X = polyval(py, Y); % Calcular Y para X (linea vertical) del XY nuestro
    X_pp = [X, X_p]; Y_p = [Y, Y];
    Y_qq = [Y, Y_next]; X_q = [X, X];
    Y = Y_next;
    ciclos_bucle = ciclos_bucle + 1;
    % plot(X_pp, Y_p, 'k'); hold on
    % plot(X_q, Y_qq, 'k'); hold on
    if ciclos_bucle > 400
        fprintf('\nEl método no converge en menos de 400 etapas\n')
        break
    end
end
ref(i) = rmin*r_ref_vec(i);
platos_total(i) = (ciclos_bucle + 1 )/ 2 - 1;
etapas_total = platos_total + 1;
end
figure(3)
plot(ref, etapas_total, 'bo')
ylim([min(etapas_total), max(etapas_total)])
xlabel('reflujo'); ylabel('etapas');



%% Funciones
% Línea de alimentación
function a = y_alim(q, X_Fa, X)
a = q/(q-1)*X - X_Fa/(q-1);
end
% Lineas operación
function f = y_rectif(r, X, xD)
f = r/(r+1)*X + 1/(r+1)*xD;
end
function g = y_esgot(Lm, Vm, R, xR, X)
g = Lm/Vm.*X - R/Vm*xR;
end
% XY
function y = f_a(T, X_a, P)
%Temperatura en Kelvin, P en Pa
X_ac = 1-X_a;
alpha = 1.1158;
R = 8.3145;
b12 = 1813.7457; b21 = -582.8139;
t12 = b12/(R*T); t21 = b21/(R*T);
G12 = exp(-alpha*t12); G21 = exp(-alpha*t21);
% Gammes
gamm1 = exp(X_ac^2*(t21*(G21/(X_a+X_ac*G21))^2+G12*t12/(X_ac+X_a*G12)^2)); % Etanol
gamm2 = exp(X_a^2*(t12*(G12/(X_ac+X_a*G12))^2+G21*t21/(X_a+X_ac*G21)^2)); % Aigua
% Pvap
Aa = 3.55959; Ba = 643.748; Ca = -198.043;
P0a = 10.^(Aa-Ba./(T+Ca)).*100000; % Aigua
Aac = 4.68206; Bac = 1642.54; Cac = -39.764;
P0ac = 10.^(Aac-Bac./(T+Cac)).*100000;
y = gamm1*X_a*P0a + gamm2*X_ac*P0ac - P;
end
function y = gamm1_f(T, X_a)
%Temperatura en Kelvin, P en Pa
X_ac = 1-X_a;
alpha = 0.2997;
R = 8.3145;
b12 = 900.3907; b21 = -204.0719;
t12 = b12/(R*T); t21 = b21/(R*T);
G12 = exp(-alpha*t12); G21 = exp(-alpha*t21);
% Gammas
y = exp(X_ac^2*(t21*(G21/(X_a+X_ac*G21))^2+G12*t12/(X_ac+X_a*G12)^2)); % Etanol
end