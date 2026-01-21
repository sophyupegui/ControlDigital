%% SALOME ESPITIA & SOPHIA UPEGUI - LAB 3 CONTROL DIGITAL
% 23/04/24

clear all
clc
close all

%% PLANTA

Tau = 42.03;
K = 0.2076;
Theta = 0.01;

N = K;
D = [Tau 1];

Gs = tf(N, D, 'inputdelay', Theta)
Gcl = feedback(Gs, 1)

G_SR = tf(N, D);

%% TIEMPO DE MUESTREO

%Criterio ancho de banda POR
Wc = 0.042; %bode
Ws = 12*Wc
Ts = 2*pi/Ws
HGz1 = c2d(Gs,Ts)

%Criterio Tao equivalente
Ts2_1 = Tau*0.2 
Ts2_2 = Tau*0.6
HGz2 = c2d(Gs,Ts2_1)


%% DISCRETIZACION

GH2 = c2d(Gs,Ts2_1);
step(Gs)
hold on
step(GH2) % Describe el sistema de forma adecuada
hold off

%% GANANCIA LIMITE

bode(Gs) %NO PASA POR 180° --> NO SE PUEDE GANANCIA LIMITE (KLIM INFINITO)

%% CURVA DE REACCION

thetap = Theta + Ts2_1/2;
thetap_tau = thetap/Tau; %Se puede considerar el metodo (esta entre 0.1 < theta' < 1)

%Controlador P 
% Kp_2 = tau/(K*thetap); %q0
% Dz_Cr = Kp_2

%Controlador PI
Kp_2 = 0.9*Tau/(K*thetap)
Ti_2 = 3*thetap
q0_2 = Kp_2*(1+Ts2_1/(2*Ti_2))
q1_2 = Kp_2*(Ts2_1/(2*Ti_2)-1)
Dz_Cr = tf([q0_2 q1_2],[1 -1], Ts2_1) 

Dz_Cr_cl = feedback(Dz_Cr*GH2, 1);
step(Dz_Cr_cl*40, GH2*40)  % Estabiliza, pero oscila mucho --> sintonizar

%% SINTONIZACION CURVA DE REACCION 

Ts = Ts2_1; % definir Ts seleccionado

%Primera iteración
Kp_s1 = 0.1;
Ti_s1 = 0.25; 
q0_s1 = Kp_s1*(1+Ts/(2*Ti_s1));
q1_s1 = Kp_s1*(Ts/(2*Ti_s1)-1);
Dz_Cr_s1 = tf([q0_s1 q1_s1],[1 -1], Ts) 
Dz_Cr_cl_s1 = feedback(Dz_Cr_s1*HGz2, 1); 
step(Dz_Cr_cl_s1) % oscila

% Segunda iteración
Kp_s2 = 0.05;
Ti_s2 = 0.9;
q0_s2 = Kp_s2*(1+Ts/(2*Ti_s2));
q1_s2 = Kp_s2*(Ts/(2*Ti_s2)-1);
Dz_Cr_s2 = tf([q0_s2 q1_s2],[1 -1], Ts) 
Dz_Cr_cl_s2 = feedback(Dz_Cr_s2*HGz2, 1); 
step(Dz_Cr_cl_s2) % tiene sobreimpulso

% Tercera iteración
Kp_s3 = 0.03;
Ti_s3 = 1;
q0_s3 = Kp_s3*(1+Ts/(2*Ti_s3));
q1_s3 = Kp_s3*(Ts/(2*Ti_s3)-1);
Dz_Cr_s3 = tf([q0_s3 q1_s3],[1 -1], Ts) 
Dz_Cr_cl_s3 = feedback(Dz_Cr_s3*HGz2, 1); 
step(Dz_Cr_cl_s3) % ya no tiene sobreimpulso, pero tiene un ts muy grande

% Cuarta iteracion
Kp_s1 = 0.01;
Ti_s1 = 0.8;
q0_s1 = Kp_s1*(1+Ts2_1/(2*Ti_s1));
q1_s1 = Kp_s1*(Ts2_1/(2*Ti_s1)-1);
Dz_Cr_s4 = tf([q0_s1 q1_s1],[1 -1], Ts2_1) 
Dz_Cr_cl_s4 = feedback(Dz_Cr_s4*HGz2, 1)
step(Dz_Cr_cl_s4*40, GH2*40)  % no tiene sobreimpulso y reduce ts


%% ASIGNACION DE POLOS EN TIEMPO DISCRETO

syms q0_Ap q1_Ap q2_Ap z a

%Controlador P - simbolica
%Dz_Ap = q0_Ap;

%Controlador PI - simbolica
Dz_Ap = (q0_Ap*z+q1_Ap)/(z-1);

%Controlador PID - simbolica
%Dz_Ap = (q0_Ap*z^2+q1_Ap*z+q2_Ap)/(z*(z-1));

Gh = (0.03759*z + 4.044e-05)/(z^2 - 0.8187*z); %Cambiar dependiendo de GH
EC_Ap = 1+Dz_Ap*Gh;
EC_Ap = collect(expand(EC_Ap)) %solo importa den
EC_Ap = vpa(collect((230584300921369395200000*z^3 + (8667663871634275565568*q0_Ap - 419363668085694519050240)*z^2 + (9324829129260178125*q0_Ap + 8667663871634275565568*q1_Ap + 188779367164325123850240)*z + 9324829129260178125*q1_Ap)/230584300921369395200000))

% Polos
Xi = 0.8;
ts = 120;
Wn = 4/(Xi*ts);
m_z = exp(-Xi*Wn*Ts); %Magnitud de los polos 

Re = abs(m_z)*cos(Wn*Ts*sqrt(1-Xi^2)); %parte real
Im = abs(m_z)*sin(Wn*Ts*sqrt(1-Xi^2)); %parte imaginaria

eq0 = (z - Re - Im*i)*(z - Re + Im*i)*(z+a);
eq0 = vpa(collect(expand(eq0)),4)
eq1 = 0.03759*q0_Ap - a == 1.8187 - 1.256; %z^2
eq2 = 0.000040439999999999995949906406167429*q0_Ap + 0.03759*q1_Ap + 1.256*a == 0.4356 - 0.8187; %z
eq3 = 0.000040439999999999995949906406167429*q1_Ap - 0.4356*a == 0

[A B] = equationsToMatrix([eq1 eq2 eq3], [q0_Ap q1_Ap a]); 

R = vpa(linsolve(A, B),4)

% Controlador asignación de polos
q0 = 14.94;
q1 = -10.18;
Dz = tf([q0 q1], [1 -1],Ts2_1)
Dz_cl = feedback(Dz*HGz2, 1);

step(Dz_cl, HGz2) % tiene menor ts que curva de reacción, pero con sobreimpulso
grid on

%% COMPENSADORES

K = -482.2996;
KGw = tf(K*375.9152*conv([-4203 1000],[-4203 1000]), [321277156083 84060000000 1813000000])

bode(KGw) 
