clc
clear
close all

%% POR - 40

Tau_40 = 30.3;
K_40 = 0.3; %0.2923
Theta_40 = 0;

N_40 = K_40;
D_40 = [Tau_40 1];

Gs_40 = tf (N_40, D_40, 'inputdelay', Theta_40)

CI = 5.5;
U_40 = 40;
Y_40 = Gs_40*U_40+CI;
[out_40, ty_40] = step(Y_40);

rspt40 = readtable("C:\Users\sophy\OneDrive\Escritorio\EIA\S8\Control digital\GUNT_CD\toma_dato_GUNT_CD.xlsx","Sheet","s40","NumHeaderLines",490);
t_40 = rspt40.Var1;
p_40 = rspt40.Var6;

subplot(3,1,1);
plot(t_40,p_40,Color='r',LineWidth=2)
hold on
grid on
plot(ty_40, squeeze(out_40),LineWidth=1.3,Color='b')
legend('Datos recolectados','Modelo propuesto','Location','southeast')
title(['Validación del modelo POR con escalón del 40%'])
xlabel("Tiempo [s]")
ylabel("Nivel de agua [cm]")


% POR - 60
Tau_60 = 21.435;
K_60 = 0.29449; 
Theta_60 = 1.235;

N_60 = K_60;
D_60 = [Tau_60 1];

Gs_60 = tf (N_60, D_60, 'inputdelay', Theta_60)

U_60 = 60;
Y_60 = Gs_60*U_60+CI;
[out_60, ty_60] = step(Y_60);

rspt60 = readtable("C:\Users\sophy\OneDrive\Escritorio\EIA\S8\Control digital\GUNT_CD\toma_dato_GUNT_CD.xlsx","Sheet","s60","NumHeaderLines",485);
t_60 = rspt60.Var1;
p_60 = rspt60.Var6;
u_60 = rspt60.Var2;

subplot(3,1,2)
plot(t_60,p_60,Color='r',LineWidth=2)
hold on
grid on
plot(ty_60, squeeze(out_60),LineWidth=1.3,Color='b')
legend('Datos recolectados','Modelo propuesto','Location','southeast')
title(['Validación del modelo POR con escalón del 60%'])
xlabel("Tiempo [s]")
ylabel("Nivel de agua [cm]")


% POR - 75
Tau_75 = 33.015;
K_75 = 0.391961; 
Theta_75 = 0.805;

N_75 = K_75;
D_75 = [Tau_75 1];

Gs_75 = tf (N_75, D_75, 'inputdelay', Theta_75)

U_75 = 75;
Y_75 = Gs_75*U_75+CI;
[out_75, ty_75] = step(Y_75);

rspt75 = readtable("C:\Users\sophy\OneDrive\Escritorio\EIA\S8\Control digital\GUNT_CD\toma_dato_GUNT_CD.xlsx","Sheet","s75","NumHeaderLines",875);
t_75 = rspt75.Var1;
p_75 = rspt75.Var6;

subplot(3,1,3)
plot(t_75,p_75,Color='r',LineWidth=2)
hold on
grid on
plot(ty_75, squeeze(out_75),LineWidth=1.3,Color='b')
legend('Datos recolectados','Modelo propuesto','Location','southeast')
title(['Validación del modelo POR con escalón del 75%'])
xlabel("Tiempo [s]")
ylabel("Nivel de agua [cm]")


%% SOR - 40

K_40 = 0.292259; 
theta_40 = 14.0317; %0.062734 
wn_40 = 0.2365;
E_40 = 1.34504; 

s = tf('s');
G_40 = (K_40*wn_40^2*exp(-theta_40*s))/(s^2+2*E_40*wn_40*s+wn_40^2);

CI = 5.5;
U_40 = 40;
Y_40 = G_40*U_40+CI;
[out_40, ty_40] = step(Y_40);

rspt40 = readtable("C:\Users\sophy\OneDrive\Escritorio\EIA\S8\Control digital\GUNT_CD\toma_dato_GUNT_CD.xlsx","Sheet","s40","NumHeaderLines",490);
t_40 = rspt40.Var1;
p_40 = rspt40.Var6;

subplot(3,1,1);
plot(t_40,p_40,Color='r',LineWidth=2)
hold on
grid on
plot(ty_40, squeeze(out_40),LineWidth=1.3,Color='b')
legend('Datos recolectados','Modelo propuesto','Location','southeast')
title(['Validación del modelo SOR con escalón del 40%'])
xlabel("Tiempo [s]")
ylabel("Nivel de agua [cm]")


% SOR - 60
K_60 = 0.29449; 
theta_60 = 18; %0 
wn_60 = 0.03267;
E_60 = 1.27203; %subamortiguado! 0.27203

G_60 = (K_60*wn_60^2*exp(-theta_60*s))/(s^2+2*E_60*wn_60*s+wn_60^2);

U_60 = 60;
Y_60 = G_60*U_60+CI;
[out_60, ty_60] = step(Y_60);

rspt60 = readtable("C:\Users\sophy\OneDrive\Escritorio\EIA\S8\Control digital\GUNT_CD\toma_dato_GUNT_CD.xlsx","Sheet","s60","NumHeaderLines",485);
t_60 = rspt60.Var1;
p_60 = rspt60.Var6;

subplot(3,1,2);
plot(t_60,p_60,Color='r',LineWidth=2)
hold on
grid on
plot(ty_60, squeeze(out_60),LineWidth=1.3,Color='b')
legend('Datos recolectados','Modelo propuesto','Location','southeast')
title(['Validación del modelo SOR con escalón del 60%'])
xlabel("Tiempo [s]")
ylabel("Nivel de agua [cm]")


% SOR - 75
K_75 = 0.391961; 
theta_75 = 11.83376; 
wn_75 = 0.209425;
E_75 = 1.493762; 

G_75 = (K_75*wn_75^2*exp(-theta_75*s))/(s^2+2*E_75*wn_75*s+wn_75^2);

U_75 = 75;
Y_75 = G_75*U_75+CI;
[out_75, ty_75] = step(Y_75);

rspt75 = readtable("C:\Users\sophy\OneDrive\Escritorio\EIA\S8\Control digital\GUNT_CD\toma_dato_GUNT_CD.xlsx","Sheet","s75","NumHeaderLines",875);
t_75 = rspt75.Var1;
p_75 = rspt75.Var6;

subplot(3,1,3);
plot(t_75,p_75,Color='r',LineWidth=2)
hold on
grid on
plot(ty_75, squeeze(out_75),LineWidth=1.3,Color='b')
legend('Datos recolectados','Modelo propuesto','Location','southeast')
title(['Validación del modelo SOR con escalón del 75%'])
xlabel("Tiempo [s]")
ylabel("Nivel de agua [cm]")


%% Criterio ancho de banda POR

Tau = 30.3;
K = 0.3; %0.2923
Theta = 0;

N = K;
D = [Tau 1];

Gs = tf (N, D, 'inputdelay', Theta)
Gcl = feedback(Gs, 1)

Wc = 0.042; %bode
Ws = 12*Wc
Ts = 2*pi/Ws
HGz = c2d(Gs,Ts)
step(Gs)
hold on
step(HGz)


%% Criterio ancho de banda SOR

G75 = tf(0.01719,[1, 0.6257, 0.04386]) %sin retardo!
Gcl_75 = feedback(G75,1)

Wc2 = 0.114; %bode
Ws2 = 12*Wc2
Ts2 = 2*pi/Ws2
HGz2 = c2d(G75,Ts2)
step(G75)
hold on
step(HGz2)

%% Estabilidad
syms Kp z w
EC = 1+ Kp*0.1012/(z-0.6627)
EC = collect(EC,z)
%Jury
Q1 = (10000*1 + 1012*Kp - 6627)
Q_1 = (-1)(10000(-1) + 1012*Kp - 6627)

%% Routh
Z = (w+1)/(w-1);
ECw = (10000*Z + 1012*Kp - 6627)
ECw = collect(ECw, w)

%% Controlador proporcional
Kp0 = 1;
Kp1 = -2;
Kp2 = 15;
Kp3 = 17;


c0 = feedback(HGz*Kp0,1)
c1 = feedback(HGz*Kp1,1)
c2 = feedback(HGz*Kp2,1)
c3 = feedback(HGz*Kp3,1)


step(c0,c1,c2)
grid on
figure()
step(c3)
grid on

%%

syms w
Z=(1+Ts/2*w)/(1-Ts/2*w)
HGw=(0.1012)/(Z-0.6627)
collect(HGw,w)

%%

HGw=tf([-126500*pi, 63756],[2078375*pi,  212499])
bode(HGw)

figure(1)
rlocus(c0)
xlim([-3 1])
