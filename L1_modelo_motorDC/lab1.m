%% step 45

Tau_45 = 0.18;
K_45 = 0.90318;
Theta_45 = 0.01;

N_45 = K_45;
D_45 = [Tau_45 1];

Gs_45 = tf (N_45, D_45, 'inputdelay', Theta_45)
step(Gs_45)
hold on 

%% step 10
Tau_10 = 0.345;
K_10 = 1.53541;
Theta_10 = 0.055;

N_10 = K_10;
D_10 = [Tau_10 1];

Gs_10 = tf (N_10, D_10, 'inputdelay', Theta_10)
step(Gs_10)
hold on

%% step 20

Tau_20 = 0.315;
K_20 = 1.26053;
Theta_20 = 0;

N_20 = K_20;
D_20 = [Tau_20 1];

Gs_20 = tf (N_20, D_20, 'inputdelay', Theta_20)

% CI 45,68050845
% step 20
Y = Gs_20*20+45.68050845;
[out, ty] = step(Y);

% datos
rsptaN = readtable("C:\Users\sophy\OneDrive\Escritorio\EIA\S8\Control digital\assignment1.xlsx","Sheet","Sheet1");
t = rsptaN.Var1;
m = rsptaN.Var4;

tt = assignment1S1.SamplesDutyCycle;
mm = assignment1S1.MagnitudYAxis;

figure
plot(tt,mm,Color='r',LineWidth=1.2)
hold on
grid on
ylim([0 100])
plot(ty, squeeze(out),LineWidth=1.1,Color='b')
legend('Datos recolectados','Modelo propuesto','Location','southeast')
title('Validación de la aproximación POR del nivel')
xlabel("Tiempo [s]")
ylabel("Porcentaje [%]")



%%
close all
clc

Ra = 66.667;
Za = 2.18;
XL = 66.7032;
La = 0.0608;
Kv = 0.00888/5;
B = 1.4573*(10^(-6));
J = 2.2473*10^(-7);



Gw = tf([Kv], [J*La, (J*Ra+La*B), (Ra*B+Kv^2)])
Gt = tf([Kv], [J*La, (J*Ra+La*B), (Ra*B+Kv^2) 0])

Gws = tf([Kv/(J*La)], [1, (J*Ra+La*B)/(J*La), (Ra*B+Kv^2)/(J*La)])
%step(Gws)
Y = Gws*12 + 84.5;
[out, ty] = step(Y);

t = assignment1S4.t;
v = assignment1S4.rpm;

figure
%plot(t,v,Color='r',LineWidth=1.2)
hold on
grid on
plot(ty, squeeze(out),LineWidth=1.1,Color='b')
legend('Datos recolectados','Modelo propuesto','Location','southeast')
title(['Validación del modelo' ...
    ''])
xlabel("Tiempo [s]")
ylabel("Velocidad [rpm]")

% solo comparo w porque tengo datos es de vel
% la funcion parametrica la obtengo para un modelo 
% en el cual el motor opera a voltaje nominal, me 
% da velocidad nominal 
% 50 es 
% el torque peude ser considerado perturbacion
% vamos a controlar posicion 


