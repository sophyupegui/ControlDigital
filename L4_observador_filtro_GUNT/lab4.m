%Parametros

Ra = 66.667;
Za = 2.18;
XL = 66.7032;
La = 0.0608;
Kv = 0.00888/4.6;
B = 1.4573*(10^(-6))*4;
J = 19.7473*10^(-7);


Gws = tf([Kv/(J*La)], [1, (J*Ra+La*B)/(J*La), (Ra*B+Kv^2)/(J*La)])
%step(Gws)
[out, ty] = step(Gws);

% ts = assignment1S4.t;
% v = assignment1S4.rpm;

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

% Espacio de estados
A = [-Ra/La -Kv/La; Kv/J -B/J];
B = [1/La; 0];
C = [1 0; 0 1];
D = [0;0];

ssm = ss(A,B,C,D)
step(ssm*12,4)

%% Discretizacion
% Settling time
ts = stepinfo(ssm).SettlingTime % tiemplo de establecimiento del step de la ft_lc
Ts = 0.05*tsV % el valor elegido de 0.05*ts<Ts<0.15*ts
Gs = c2d(GsV,Ts)
step(GsV,Gs)

%Bode
wc = 3.57; % el valor de x en el bode
ws = 12*wc; % el valor elegido de 8*wc<ws<12*wc
Ts1 = 2*pi()/ws


