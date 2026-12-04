%Newton Raphson, resolución vm con RK y RKS (comparación)
close all
clear all
clc

% Condiciones de operación (input)
T_min = 80; % ºC
T_max = 200; % ºC
P_bar = 1; % bar
n_p = 10000; % Cantidad de puntos

% Condiciones críticas de la substáncia (VAM) (input)
Tc = 525.15; % Temperatura crítica
Pc = 42*100000; % Presión crítica
w = 0.35; % Factor acéntrico

% n
T_celsius = linspace(T_min, T_max, n_p); % ºC
T = T_celsius + 273.15; % K
P = P_bar*100000; % Pa
R = 8.3145;

% RK
tol = 1.e-12; itermax = 100; iter = 0; err = 1; v = 0.01; h = 1.e-15;
for j = 1:numel(T)
    for i=1:itermax
        vold=v;
        df=(f(vold+h, T(j), P, Tc, Pc)-f(vold, T(j), P, Tc, Pc))/h;
        v = vold-f(vold, T(j), P, Tc, Pc)/df; % Lo que define el método
        err = abs(v-vold)/abs(vold);
        iter = iter + 1;
        if err<tol
            v1(j) = v;
            break
        end
    end
end

% RKS
tol = 1.e-12; itermax1 = 100; iter1 = 0; err1 = 1; v = 0.01; h = 1.e-15;
for j = 1:numel(T)
    for i=1:itermax1
        vold=v;
        df1=(f1(vold+h, T(j), P, Tc, Pc, w)-f1(vold, T(j), P, Tc, Pc, w))/h;
        v = vold-f1(vold, T(j), P, Tc, Pc, w)/df1; % Lo que define el método
        err1 = abs(v-vold)/abs(vold);
        iter1 = iter1 + 1;
        if err1<tol
            v2(j) = v;
            break
        end
    end
end

figure
plot(T, v1, 'r', T, v2, 'b')
ylabel('Volumen molar [m^3/mol]')
xlabel('Temperatura [K]')
title(['Comparación de volumenes molares del VAM con RK y RKS a ' num2str(P_bar), ' Bar'])
legend('RK', 'RKS')

for i = 1:numel(T)
    dv(i) = abs(v1(i)-v2(i));
end
dv_f = find(dv >= max(dv), 1);

fprintf('El punto donde hay mas diferencia es:\n\n %18.2f K \n\nCon una variación de:\n\n %18.4e m^3/mol', T(dv_f), max(dv))

function y = f(v, T, P, Tc, Pc)
R = 8.3145;

% Parámetros de RK
a = 0.42748*R^2*T^2.55/Pc;
b = 0.08664*R*Tc/Pc;

% Función iter volumen molar según RK
y = R*T/P + b - a*(v-b)/(T^0.5*P*v.*(v+b))-v;
end

function z = f1(v, T, P, Tc, Pc, w)
R = 8.3145;

Tr = T/Tc;
ac = 0.42748*R^2*Tc^2/Pc;
k = 0.48+1.574*w-0.176*w^2;
alpha = (1+k*(1-Tr^0.5))^2;

% Parámetros de RKS
a = ac*alpha;
b = 0.08664*R*Tc/Pc;

% Función iter volumen molar según RKS
z = R*T/P + b - a*(v-b)/(P*v.*(v+b))-v;
end