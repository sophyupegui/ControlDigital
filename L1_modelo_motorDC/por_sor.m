%% POR

syms tau theta;

Y1 = 10;
Y2 = 20;
delta_Y = Y2-Y1;

U = 40;

K = delta_Y/U;

t1 = 1;
t2 = 2;

e283 = theta + tau/3 == t1;
e632 = theta + tau == t2;

sol = solve([e283, e632], [tau, theta]);

Tau = double(sol.tau);
Theta = double(sol.theta);

N = K;
D = [Tau 1];

Gs = tf (N, D, 'inputdelay', Theta)

CI = 40;
Y = Gs*U+CI;
[out, ty] = step(Y);

%rspt = readtable("C:\Users\sophy\OneDrive\Escritorio\EIA\S8\Control digital\GUNT_CD\toma_dato_GUNT_CD.xlsx","Sheet","s40","NumHeaderLines",490);
t = rspt.Var1;
p = rspt.Var3;
u = rspt.Var5;

figure
plot(t,p,Color='r',LineWidth=2)
hold on
grid on
plot(ty, squeeze(out),LineWidth=1.3,Color='b')
legend('Datos recolectados','Modelo propuesto','Escalón','Location','southeast')
title(['Validación del modelo POR con escalón del 45%'])
xlabel("Tiempo [s]")
ylabel("Porcentaje [%]")


%% SOR

s = tf('s');

Y1 = 10.9376;
Y2 = 69.7317;
delta_Y = Y2-Y1;

U = 75;

K = delta_Y/U;

t1 = 5.54;
t2 = 21.22;
t3 = 55.17;

x = (t2-t1)/(t3-t1);

E = (0.0805 - 5.547*((0.475-x)^2))/(x-0.356);

if E>=1
    F2 = 2.6*E-0.6;
elseif E<1
    F2 = 0.708*(2.811^E)-0.6;
end

wn = F2/(t2-t1);

F3 = 0.922*(1.66^E);

Theta = t2 - F3/wn;

G = (K*wn^2*exp(-Theta*s))/(s^2+2*E*wn*s+wn^2);

CI = 5;
Y = G*U+CI;
[out, ty] = step(Y);

rspt = readtable("C:\Users\sophy\OneDrive\Escritorio\EIA\S8\Control digital\GUNT_CD\toma_dato_GUNT_CD.xlsx","Sheet","s75","NumHeaderLines",875);
t = rspt.Var1;
p = rspt.Var6;

figure
plot(t,p,Color='r',LineWidth=2)
hold on
grid on
plot(ty, squeeze(out),LineWidth=1.3,Color='b')
legend('Datos recolectados','Modelo propuesto','Location','southeast')
title(['Validación del modelo SOR con escalón del 75%'])
xlabel("Tiempo [s]")
ylabel("Nivel de agua [cm]")

