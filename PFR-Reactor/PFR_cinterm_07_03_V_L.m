% Conversión de una reación en un PFR

clear; close all; clc

% Resolución ODEs
d = 0.0254;
T0 = 1150; X0 = 0; ent = [T0, X0];
Vmax = 10; Vspan = [0 Vmax];
options = odeset('Events', @stopIntegration, 'RelTol', 1e-6, 'AbsTol', 1e-8);
[V, x] = ode45(@(V, x) dxdV(V, x, T0), Vspan, ent, options);
T = x(:, 1); X = x(:, 2);
A = pi*(d/2)^2;
L = V./A;
% Representación gráfica
figure(1)
subplot(2,1,1)
plot(V, X, 'r')
xlabel('V'); ylabel('X')
title('Volum - Conversió')
subplot(2,1,2)
plot(V, T, 'r')
xlabel('V'); ylabel('T')
title('Volum - Temperatura')
figure(2)
subplot(2,1,1)
plot(L, X, 'r')
xlabel('L'); ylabel('X')
title('Longitud - Conversió')
subplot(2,1,2)
plot(L, T, 'r')
xlabel('L'); ylabel('T')
title('Longitud - Temperatura')
fprintf('T final: %.2f K\nX final: %f\nV final: %e m^3\nL final: %f', T(end), X(end), V(end), L(end))

% Ecuaciones diferenciales
function f = dxdV(V, x, T0)
T = x(1); X = x(2);
eps = 1; R = 8.3145; P0 = 1.62*101325; m0 = 8000*1000/3600; % g/s
MMac = 58.08; nt = 1000; % Número tubos
Cac_0 = P0/(R*T0);
Fac_0 = m0/(MMac);
v0 = Fac_0/Cac_0/nt;
K = exp(34.34-(34277./T));
Hr = 80.77*1000; % J/mol
Cp_ac = 160; Cp_et = 85; Cp_me = 72; % J/mol K
ACp = (Cp_et+Cp_me)-Cp_ac;
Oac = 1; Oet = 0; Ome = 0; % Inventados
d = 0.0254; U = 110; a = 4/d;
Ta = 1150; Tref = 298; % Temperaturas
ra = K*Cac_0*(1-X)/(1+X)*(T0./T);
dTdV = (U*a*(Ta-T)-ra*Hr*(T-Tref))/(Fac_0*(Oac*Cp_ac+Oet*Cp_et+Ome*Cp_me+ACp*X));
dXdV = (K*(1-X)*T0)/(v0*(1+eps*X)*T);

f = [dTdV; dXdV];
end
% Funcion de parade del ODE solver

% function [value, isterminal, direction] = stopIntegration(V, x)
%     targetTemp = 1200;
%     value = x(1) - targetTemp; % Queremos que T - 1200 = 0
%     isterminal = 1; % Detener la integración
%     direction = 1; % Detectar cuando T sube y cruza 1200
% end

% Funcion de parade del ODE solver
function [value, isterminal, direction] = stopIntegration(V, x)
    L = 8; A =pi*(0.0254/2)^2;
    targetV = L*A;
    value = V - targetV; 
    isterminal = 1; % Detener la integración
    direction = 1; % Detectar cuando L sube y cruza 8m
end
