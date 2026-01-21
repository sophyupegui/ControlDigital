clc
close all
clear

%% Modelo POR

Tau = 30.3;
K = 0.3; %0.2923
Theta = 0.01; %0 --> pero necesito un tris de delay para controladores

N = K;
D = [Tau 1];
rootD = roots(D);

G = tf (N, D, 'inputdelay', Theta)

CI = 5.5;
U = 40;
Y = G*U+CI;
[out_40, ty_40] = step(Y);

rspt = readtable("C:\Users\sophy\OneDrive\Escritorio\EIA\S8\Control digital\GUNT_CD\toma_dato_GUNT_CD.xlsx","Sheet","s40","NumHeaderLines",490);
t = rspt.Var1;
p = rspt.Var6;

figure;
plot(t,p,Color='r',LineWidth=2)
hold on
grid on
plot(ty_40, squeeze(out_40),LineWidth=1.3,Color='b')
legend('Datos recolectados','Modelo propuesto','Location','southeast')
title(['Validación del modelo POR con escalón del 40%'])
xlabel("Tiempo [s]")
ylabel("Nivel de agua [cm]")

% Discretizar
Ts = 12;

%Bode
bode(G) %NO PASA POR 180°

%% ZN Ganancia Limite - Controlador P

%Acordarse que si Klim = ∞ no usar este metodo
%Hallar Ganancia limite y frecuencia limite
[Klim, ~, Wlim, ~] = margin(G); %KLIM = INF --> NO PUEDO USAR ESTE METODO
Ku = Klim;
Tu = (2*pi())/Wlim;
%Ganancias de controlador
Kp = 0.5*Ku;

%Función
q0 = Kp;
Nu = q0;
De = 1;
C = tf(Nu,De) %funcion de trans del controlador

%Conexion en serie (Controlador ---> Planta)
GC = feedback(G*C,1)
%Grafica de Control
step (GC)
hold on

%% ZN Ganancia Limite - Controlador PI
%Acordarse que si Klim = ∞ no usar este metodo
%Hallar Ganancia limite y frecuencia limite
[Klim, ~, Wlim, ~] = margin(G);
Ku = Klim;
Tu = (2*pi())/Wlim;
%Ganancias de controlador
Kp = 0.45*Ku;
Tau_i = 0.83*Tu;
Ki = Kp/Tau_i;

%Función
q0 = Kp*(1+Ts/(2*Tau_i))
q1 = Kp*(Ts/(2*Tau_i) - 1)

Nu = [q0 q1]
De = [1 -1]
C = tf(Nu,De)

%Conexion en serie (Controlador ---> Planta)
GC = feedback(G*C,1);
%Grafica de Control
step(GC)


%% ZN Ganancia Limite - Controlador PID

%Acordarse que si Klim = ∞ no usar este metodo
%Hallar Ganancia limite y frecuencia limite
[Klim, ~, Wlim, ~] = margin(G);
Ku = Klim;
Tu = (2*pi())/Wlim;

%Ganancias de controlador
Kp = 0.6*Ku
Tau_i = 0.5*Tu
Tau_d = 0.125*Tu
Ki = Kp/Tau_i
Kd = Kp*Tau_d

% Sintonizar
Ki = 0;
Kd =0

%Funcion
q0 = Kp*(1 + Ts/(2*Tau_i) + Tau_d/Ts)
q1 = Kp*(Ts/(2*Tau_i) - (2*Tau_d)/Ts - 1)
q2 = (Kp*Tau_d)/Ts
Nu = [q0 q1 q2]
De = [1 -1 0]
C = tf(Nu,De)


%Conexion en serie (Controlador ---> Planta)
GC = feedback(G*C,1);
%Grafica de Control
step(GC)

%% ZN curva de reaccion - Controlador P

%Ganancias de controlador
Kp = Tau/(K*Theta);

%Funcion
Nu = [Kp];
De = [1];
C = tf(Nu,De)

%Conexion en serie (Controlador ---> Planta)
GC = feedback(G*C,1)
%Grafica de Control
step (GC)
hold on

%% ZN curva de reaccion - Controlador PI

%Ganancias de controlador
Kp = (0.9*Tau)/(K*Theta)
Tau_i = 3.33*Theta
Ki = Kp/Tau_i

% 

%Funcion
Nu = [Kp Ki];
De = [1 0];
C = tf(Nu,De)

%Conexion en serie (Controlador ---> Planta)
GC = feedback(G*C,1);

%Grafica de Control
step(GC)

%% ZN curva de reaccion - Controlador PID

%Ganancias de controlador
Kp = (1.2*Tau)/(K*Theta); %12120
Tau_i = 2*Theta;
Ki = Kp/Tau_i;
Tau_d = 0.5*Theta;
Kd = Kp*Tau_d; %60.6

%Sintonizar
Gd = c2d(G,1)
rlocus(Gd)
%Kp = 0;

%Funcion
n = 1; %CAMBIAR POLO NO DOMINANTE CUALQUIERA
Nu = [Kd Kp Ki];
De = [1 n 0];
C = tf(Nu, De)

%Conexion en serie (Controlador ---> Planta)
GC = feedback(G*C,1);

%Grafica de Control
step(GC)
hold on