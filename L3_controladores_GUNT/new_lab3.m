clc
close all
clear

%% Modelo POR

tau = 30.3;
K = 0.3; %0.2923
theta = 0.01; %0 --> pero necesito un tris de delay para controladores

N = K;
D = [tau 1];
rootD = roots(D);

Gs = tf (N, D, 'inputdelay', theta)

Gcl = feedback(Gs, 1)

Wc = 0.042; %bode
Ws = 12*Wc
Ts = 2*pi/Ws
HGz = c2d(Gs,Ts)

% CI = 5.5;
% U = 40;
% Y = G*U+CI;
% [out_40, ty_40] = step(Y);
% 
% rspt = readtable("C:\Users\sophy\OneDrive\Escritorio\EIA\S8\Control digital\GUNT_CD\toma_dato_GUNT_CD.xlsx","Sheet","s40","NumHeaderLines",490);
% t = rspt.Var1;
% p = rspt.Var6;

% figure;
% plot(t,p,Color='r',LineWidth=2)
% hold on
% grid on
% plot(ty_40, squeeze(out_40),LineWidth=1.3,Color='b')
% legend('Datos recolectados','Modelo propuesto','Location','southeast')
% title(['Validación del modelo POR con escalón del 40%'])
% xlabel("Tiempo [s]")
% ylabel("Nivel de agua [cm]")

%Bode
bode(Gs) %NO PASA POR 180° --> NO SE PUEDE GANANCIA LIMITE (KLIM INFINITO)

%% Curva de reacción
thetap = theta + Ts/2;
thetap_tau = thetap/tau; %Se puede considerar el metodo?

%Controlador P 
% Kp_2 = tau/(K*thetap); %q0
% Dz_Cr = Kp_2

%Controlador PI
Kp_2 = 0.9*tau/(K*thetap)
Kp_2 = 0.9*tau/(K*thetap)
Ti_2 = 3*thetap
q0_2 = Kp_2*(1+Ts/(2*Ti_2))
q1_2 = Kp_2*(Ts/(2*Ti_2)-1)
Dz_Cr = tf([q0_2 q1_2],[1 -1], Ts) 

%Controlador PID
% Kp_2 = 1.2*tau/(K*thetap)
% Ti_2 = 2*thetap
% Td_2 = 0.5*thetap
% q0_2 = Kp_2*(1+Ts/(2*Ti_2)+Td_2/Ts)
% q1_2 = Kp_2*(Ts/(2*Ti_2)-((2*Td_2)/Ts)-1)
% q2_2 = Kp_2*Td_2/Ts
% Dz_Cr = tf([q0_2 q1_2 q2_2],[1 -1 0], Ts) 

Dz_Cr_cl = feedback(Dz_Cr*HGz, 1);

step(Dz_Cr_cl*40, HGz*40) 
grid on
legend(["Curva de reacción","G(z)"])

%% Sintonización - PI Curva de reacción
%Primera iteración
Kp_s1 = 0.1;
Ti_s1 = 0.25; 
q0_s1 = Kp_s1*(1+Ts/(2*Ti_s1));
q1_s1 = Kp_s1*(Ts/(2*Ti_s1)-1);
Dz_Cr_s1 = tf([q0_s1 q1_s1],[1 -1], Ts) 

Dz_Cr_cl_s1 = feedback(Dz_Cr_s1*HGz, 1); %cambiar dependiendo de la discretizacion
%step(Dz_Cr_cl_s1)

%% Segunda iteración
Kp_s2 = 0.05;
Ti_s2 = 0.9;
q0_s2 = Kp_s2*(1+Ts/(2*Ti_s2));
q1_s2 = Kp_s2*(Ts/(2*Ti_s2)-1);
Dz_Cr_s2 = tf([q0_s2 q1_s2],[1 -1], Ts) 

Dz_Cr_cl_s2 = feedback(Dz_Cr_s2*HGz, 1); %cambiar dependiendo de la discretizacion
%step(Dz_Cr_cl_s2)

%% Tercera iteración
Kp_s3 = 0.04;
Ti_s3 = 1;
q0_s3 = Kp_s3*(1+Ts/(2*Ti_s3));
q1_s3 = Kp_s3*(Ts/(2*Ti_s3)-1);
Dz_Cr_s3 = tf([q0_s3 q1_s3],[1 -1], Ts) 

Dz_Cr_cl_s3 = feedback(Dz_Cr_s3*HGz, 1); %cambiar dependiendo de la discretizacion
%step(Dz_Cr_cl_s3)

%% Cuarta iteración
Kp_s4 = 0.03;
Ti_s4 = 0.85;
q0_s4 = Kp_s4*(1+Ts/(2*Ti_s4));
q1_s4 = Kp_s4*(Ts/(2*Ti_s4)-1);
Dz_Cr_s4 = tf([q0_s4 q1_s4],[1 -1], Ts) 

Dz_Cr_cl_s4 = feedback(Dz_Cr_s4*HGz, 1); %cambiar dependiendo de la discretizacion
%step(Dz_Cr_cl_s4)

%%
step(Dz_Cr_cl_s1, Dz_Cr_cl_s2,Dz_Cr_cl_s3,Dz_Cr_cl_s4, Dz_Cr_cl, HGz) 
grid on
legend(["Curva de reacción - sintonizada 1 iteración","Curva de reacción - sintonizada 2 iteración","Curva de reacción - sintonizada 3 iteración","Curva de reacción - sintonizada 4 iteración", "Curva de reacción","G(z)"])



