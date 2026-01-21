clc
clear
close all

%% Energias

syms m1 m2 l1 I0 Ic2 g q1(t) q2(t) 
syms tau1 F %las no conservativas las expresamos como tau y F para fuerza

cm1(1,1) = (11/2)*cos(q1); % posicion x de centro de masa 1
cm1(2,1) = (11/2)*sin(q1); % posicion y de centro de masa 1

cm2(1,1) = (l1+q2)*cos(q1);
cm2(2,1) = (l1+q2)*sin(q1);

dcm1dt = diff(cm1,t); %derivada de posicion = velocidad de centro de masa
dcm2dt = diff(cm2,t);

v1cm1 = simplify(expand(dcm1dt(1,1)^2+dcm1dt(2,1)^2)); %x^2 + y^2
v2cm2 = simplify(expand(dcm2dt(1,1)^2+dcm2dt(2,1)^2));

q1d = diff(q1(t),t)
q2d = diff(q2(t),t) 

U = m2*g*(l1+q2)*sin(q1)+m1*g*(l1/2)*sin(q1) %energia potencial total

k1 = (1/2)*Io*q1d^2
k2 = (1/2)*m2*(v2cm2) + (1/2)*Ic2*q1d^2

K = k1+k2 %energia cinetica total


%% Lagrange

% Para variable generalizada q1:
% 1. d/dt (dK/dq1d) 
% Primero lo interno: dK/dq1q
% Después lo externo: d/dt(ans de primer paso)
dKdq1d = diff(K,q1d); %parte 2 1
dKdq1d_dt = simplify(diff(dKdq1d,t)); %parte 2

% 2. dK/dq1
dKdq1 = diff(K,q1); % = 0

% 3. dU/dq1
dUdq1 = diff(U,q1); 

% 4. Fuerzas no conservativas (Qnc)
Q1 = tau1;

% Para variable generalizada q2:
% 1. d/dt (dK/dq1d) 
% Primero lo interno: dK/dq1q
% Después lo externo: d/dt(ans de primer paso)
dKdq2d = diff(K,q2d);
dKdq2d_dt = simplify(diff(dKdq2d,t));

% 2. dK/dq2
dKdq2 = simplify(diff(K,q2));

% 3. dU/dq2
dUdq2 = diff(U,q2);

% 4. Qnc
Q2 = Fq2;

%Resultados:
R1 = dKdq1d_dt - dKdq1 + dUdq1 - Q1
R2 = dKdq2d_dt - dKdq2 + dUdq2 - Q2

%% Sustitucion para poner bonito :)

% diff(q1(t), t, t) = q1_dd diff(q2(t), t, t) = q2_dd
% diff(q1(t), t) = q1_d, diff(q2(t), t, t) = q2_d

% diff_dd = [diff(q1(t),t,t),diff(q2(t),t,t)];
% var_d = [q1_dd,q2_dd];

R1_subs = subs(R1, diff_dd, var_d)
R2_subs = subs(R2, diff_dd, var_d)

