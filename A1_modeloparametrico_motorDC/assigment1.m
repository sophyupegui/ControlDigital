clc
clear
close all

%% POR - 45

Tau_45 = 0.18;
K_45 = 0.9085; 
Theta_45 = 0.01;

N_45 = K_45;
D_45 = [Tau_45 1];

Gs_45 = tf (N_45, D_45, 'inputdelay', Theta_45)

CI = 40;
U = 75-30;
Y = Gs_45*U+CI;
[out, ty] = step(Y);

rspta45 = readtable("C:\Users\sophy\OneDrive\Escritorio\EIA\S8\Control digital\assignment1.xlsx","Sheet","POR - 45");
t_45 = rspt45.t;
p_45 = rspt45.x_;
u_45 = rspt45.hhh;

figure
plot(t_45,p_45,Color='r',LineWidth=2)
hold on
grid on
plot(ty, squeeze(out),LineWidth=1.3,Color='b')
% hold on
% plot(t_45,u_45,LineWidth=1.3,Color='r')
legend('Datos recolectados','Modelo propuesto','Escalón','Location','southeast')
legend('Datos recolectados','Modelo propuesto','Location','southeast')
title(['Validación del modelo POR con escalón del 45%'])
xlabel("Tiempo [s]")
ylabel("Porcentaje [%]")


%% POR - 10

Tau_10 = 0.405; 
K_10 = 1.63; 
Theta_10 = 0; %-0.005

N_10 = K_10;
D_10 = [Tau_10 1];

Gs_10 = tf (N_10, D_10, 'inputdelay', Theta_10)

CI = 45.1;
U = 10;
Y = Gs_10*U+CI;
[out, ty] = step(Y);

rsptaN_10 = readtable("C:\Users\sophy\OneDrive\Escritorio\EIA\S8\Control digital\assignment1.xlsx","Sheet","POR 10","NumHeaderLines",0);
t_10 = rsptaN_10.Var1;
p_10 = rsptaN_10.Var4;
%u_10 = rsptaN_10.Var2;

figure
plot(t_10,p_10,Color='r',LineWidth=2)
hold on
grid on
ylim([35 65])
plot(ty, squeeze(out),LineWidth=1.3,Color='b')
% hold on
% plot(t_10,u_10,LineWidth=1.3,Color='r')
legend('Datos recolectados','Modelo propuesto','Escalón','Location','southeast')
title(['Validación del modelo POR con escalón del 10%'])
xlabel("Tiempo [s]")
ylabel("Porcentaje [%]")


%% POR - 20

Tau_20 = 0.315;
K_20 = 1.275; 
Theta_20 = 0;

N_20 = K_20;
D_20 = [Tau_20 1];

Gs_20 = tf (N_20, D_20, 'inputdelay', Theta_20)

CI = 45.1;
U = 20;
Y = Gs_20*U+CI;
[out, ty] = step(Y);

rsptaN_20 = readtable("C:\Users\sophy\OneDrive\Escritorio\EIA\S8\Control digital\assignment1.xlsx","Sheet","POR 20","NumHeaderLines",0);
t_20 = rsptaN_20.Var1;
p_20 = rsptaN_20.Var4;

figure
plot(t_20,p_20,Color='r',LineWidth=2)
hold on
grid on
plot(ty, squeeze(out),LineWidth=1.3,Color='b')
legend('Datos recolectados','Modelo propuesto','Location','southeast')
title(['Validación del modelo POR con escalón del 20%'])
xlabel("Tiempo [s]")
ylabel("Porcentaje [%]")


%% SOR - 45

K_45 = 0.903178; 
theta_45 = 0; %0.062734 
wn_45 = 31.3906;
E_45 = 1.31837; 

s = tf('s');
G_45 = (K_45*wn_45^2*exp(-theta_45*s))/(s^2+2*E_45*wn_45*s+wn_45^2);

CI = 40.5;
U = 75-30;
Y = G_45*U+CI;
[out, ty] = step(Y);

rspt45 = readtable("C:\Users\sophy\OneDrive\Escritorio\EIA\S8\Control digital\assignment1.xlsx","Sheet","POR - 45","NumHeaderLines",0);
t_45 = rspt45.t;
p_45 = rspt45.x_;

figure
plot(t_45,p_45,Color='r',LineWidth=2)
hold on
grid on
plot(ty, squeeze(out),LineWidth=1.3,Color='b')
legend('Datos recolectados','Modelo propuesto','Location','southeast')
title(['Validación del modelo SOR con escalón del 45%'])
xlabel("Tiempo [s]")
ylabel("Porcentaje [%]")


%% SOR - 10

K_10 = 1.6; 
theta_10 = 0.08; 
wn_10 = 21.66881;
E_10 = 1.572569;

s = tf('s');
G_10 = (K_10*wn_10^2*exp(-theta_10*s))/(s^2+2*E_10*wn_10*s+wn_10^2);

CI = 45.1;
U = 10;
Y = G_10*U+CI;
[out, ty] = step(Y);

rsptaN_10 = readtable("C:\Users\sophy\OneDrive\Escritorio\EIA\S8\Control digital\assignment1.xlsx","Sheet","POR 10","NumHeaderLines",0);
t_10 = rsptaN_10.Var1;
p_10 = rsptaN_10.Var4;

figure
plot(t_10,p_10,Color='r',LineWidth=2)
hold on
grid on
plot(ty, squeeze(out),LineWidth=1.3,Color='b')
legend('Datos recolectados','Modelo propuesto','Location','southeast')
title(['Validación del modelo POR con escalón del 10%'])
xlabel("Tiempo [s]")
ylabel("Porcentaje [%]")

%% SOR 20

K_20 = 1.2583; 
theta_20 = 0.122469; 
wn_20 = 32.09445;
E_20 = 1.958932;

s = tf('s');
G_20 = (K_20*wn_20^2*exp(-theta_20*s))/(s^2+2*E_20*wn_20*s+wn_20^2);

CI = 45.1;
U = 20;
Y = G_20*U+CI;
[out, ty] = step(Y);

rsptaN_20 = readtable("C:\Users\sophy\OneDrive\Escritorio\EIA\S8\Control digital\assignment1.xlsx","Sheet","POR 20","NumHeaderLines",0);
t_20 = rsptaN_20.Var1;
p_20 = rsptaN_20.Var4;

figure
plot(t_20,p_20,Color='r',LineWidth=2)
hold on
grid on
plot(ty, squeeze(out),LineWidth=1.3,Color='b')
legend('Datos recolectados','Modelo propuesto','Location','southeast')
title(['Validación del modelo POR con escalón del 20%'])
xlabel("Tiempo [s]")
ylabel("Porcentaje [%]")


%% COMPARACION

%parametrico
Ra = 66.667;
Za = 2.18;
XL = 66.7032;
La = 0.0608;
Kv = 0.00888;
B = 1.4573*(10^(-6));
J = 2.2473*10^(-7);

Gws = tf([Kv/(J*La)], [1, (J*Ra+La*B)/(J*La), (Ra*B+Kv^2)/(J*La)])
Y_p = ((Gws));
[out_p, ty_p] = step(Y_p);

%POR
Tau_20 = 0.315;
K_20 = 1.275; 
Theta_20 = 0;

N_20 = K_20;
D_20 = [Tau_20 1];

Gs_20 = tf (N_20, D_20, 'inputdelay', Theta_20)

CI = 45.1;
U = 20;
Y = Gs_20*U+CI;
[out, ty] = step(Y);

rsptaN_20 = readtable("C:\Users\sophy\OneDrive\Escritorio\EIA\S8\Control digital\assignment1.xlsx","Sheet","POR 20","NumHeaderLines",0);
t_20 = rsptaN_20.Var1;
p_20 = rsptaN_20.Var4;


figure
plot(t_20,p_20,Color='r',LineWidth=2)
hold on
grid on
plot(ty, squeeze(out),LineWidth=1.8,Color='b')
% hold on
plot(ty_p, squeeze(out_p).*(100/207)+45,LineWidth=2,Color='g')
legend('Datos recolectados','Modelo POR','Modelo parámetrico','Location','southeast')
title(['Comparación de modelos obtenidos'])
xlabel("Tiempo [s]")
ylabel("Porcentaje [%]")

%% DISCRETIZACION
%SOR 45
datospor45r = readtable("assignment1.xlsx", "Sheet", "POR - 45","NumHeaderLines",0);
datospor45 = [];
datospor45.u = [];
datospor45.y = [];
for i = 1:865
    datospor45.u(i,1) = table2array(datospor45r(i,2));
    datospor45.u(i,2) = 0.01*i - 0.01;
    datospor45.y(i,1) = table2array(datospor45r(i,3));
    datospor45.y(i,2) = 0.01*i - 0.01;
end

tf1= tf([5.511],[1, 5.076]);
tf2= tf([26.29],[1, 10.25, 24.21]);
tf_por = tf([1.275],[0.315, 1]);
tf_sor = tf([890],[1, 82.77, 985.4]);
step(tf_por*45,'g')
hold on
step(tf_sor*45,'r')
hold on
step(tf1*45,'c')
hold on 
step(tf2*45,'m')

%% SOR 10

datospor10r = readtable("assignment1.xlsx", "Sheet", "POR 10", "NumHeaderLines",0);
datospor10 = [];
datospor10.u = [];
datospor10.y = [];
for i = 1:505
    datospor10.u(i,1) = table2array(datospor10r(i,2));
    datospor10.u(i,2) = 0.01*i - 0.01;
    datospor10.y(i,1) = table2array(datospor10r(i,4));
    datospor10.y(i,2) = 0.01*i - 0.01;
end

tf3= tf([3.74],[1, 2.434]);
tf4= tf([281],[1, 48.41, 183]);
tf_por = tf([1.275],[0.315, 1]);
tf_sor = tf([890],[1, 82.77, 985.4]);
step(tf_por*10,'g')
hold on
step(tf_sor*10,'r')
hold on
step(tf3*10,'c')
hold on 
step(tf4*10,'m')

%% SOR 20

datospor20r = readtable("assignment1.xlsx", "Sheet", "POR 20", "NumHeaderLines",0);
datospor20 = [];
datospor20.u = [];
datospor20.y = [];
for i = 1:951
    datospor20.u(i,1) = table2array(datospor20r(i,2));
    datospor20.u(i,2) = 0.01*i - 0.01;
    datospor20.y(i,1) = table2array(datospor20r(i,4));
    datospor20.y(i,2) = 0.01*i - 0.01;
end

tf5= tf([4.32],[1, 3.05]);
tf6= tf([586.1],[1, 138.8, 413.8]);
tf_por = tf([1.275],[0.315, 1]);
tf_sor = tf([890],[1, 82.77, 985.4]);
step(tf_por*20,'g')
hold on
step(tf_sor*20,'r')
hold on
step(tf5*20,'c')
hold on 
step(tf6*20,'m')

%%
Gol1 = tf([1.275],[0.315, 1]);
Gcl1 = feedback(Gol1,1);
%%
%Criterio ancho de banda
Wc = 7.2; %bode
Ws = 12*Wc
Ts1 = 2*pi/Ws
Gold1 = c2d(Gol1,Ts1)
step(Gol1)
hold on
step(Gold1)

%%
Gol2 = tf([890],[1, 82.77, 985.4])
Gcl2 = feedback(Gol2,1)
%%
%Criterio ancho de banda
Wc = 29.5; %bode
Ws = 12*Wc
Ts2 = 2*pi/Ws
Gold2 = c2d(Gol2,Ts2)
step(Gol2)
hold on
step(Gold2)
