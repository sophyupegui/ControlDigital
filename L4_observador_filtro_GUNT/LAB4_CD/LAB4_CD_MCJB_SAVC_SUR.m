close all
clear
clc 

%% Parametros

%Electrico
Ra=66.667 %66.6667 %Ohm
La=0.0608 %H
Kv=0.00888%/4.6 %V/Hz
Va=12 %V

%Mecanico
beta=1.4573*4e-6 %N*s/m
J=19.7473e-7 %Kg*m^2

% Espacio de estados continuo
A = [-Ra/La -Kv/La; Kv/J -beta/J]
B = [1/La; 0];
C = [1 0; 0 1];
D = [0 ; 0];

m=ss(A,B,C,D)
[out,ty] = step(m*12,4);

% Datos tomados
M=readtable("C:\Users\sophy\OneDrive\Escritorio\EIA\S8\Control digital\motor_nominal.xlsx");
t=M.Samples_Y_RPM_;
y=M.Amplitude_Y_RPM_;

% Validacion del modelo
figure(1)
plot(ty,squeeze(out))
hold on
plot(t,y)
hold off

%% Espacio de estado discretizado
% Simbolico
syms s Ts
Ap_sym = vpa(ilaplace(inv(s*eye(size(A,1))-A)),4)
Bp_sym = vpa(int(Ap_sym,0,Ts)*B,4)

Ts=0.03 % Tiempo de muestreo

% A', B', C y D
Ap=[exp(-549.7*Ts)*(cosh(546.2*Ts) - 1.001*sinh(546.2*Ts)),              -0.0002674*exp(-549.7*Ts)*sinh(546.2*Ts);
                  8.233*exp(-549.7*Ts)*sinh(546.2*Ts), exp(-549.7*Ts)*(cosh(546.2*Ts) + 1.001*sinh(546.2*Ts))]

Bp=[0.002547*exp(-3.553*Ts) - 0.01502*exp(-1096.0*Ts) + 0.01247;
      0.06178*exp(-1096.0*Ts) - 19.06*exp(-3.553*Ts) + 19.0]

C = eye(2); 
D = zeros(2, 1);

mm = ss(Ap, Bp, C, D,Ts)
[out_d,ty_d]=step(mm*12,4)

% Graficar corriente
figure(2)
plot(ty_d, squeeze(out_d(:, 1)), 'b')
xlabel('Tiempo (s)');
ylabel('Corriente (A)');
title('Respuesta al escalón de la corriente');
grid on;

% Graficar velocidad
figure(3)
plot(ty_d, squeeze(out_d(:, 2)), 'r');
xlabel('Tiempo (s)');
ylabel('Velocidad (RPM)');
title('Respuesta al escalón de la velocidad');
grid on;

% -------------------------------------
%% Luenberger
%Simbolico
syms z L1 L2
Ec=vpa(z*eye(2)-Ap+[L1 0;0 L2]*C,4)
Ec=vpa(collect(det(Ec),z),4)

% Observabilidad
rank(Ap,Bp)
o = obsv(Ap,C);
rank(o)

% Ecuacion caracteristica deseada
polos_sistema = eig(A);
alpha = 2; 
polos_observador = alpha * polos_sistema;
ec_deseada = poly(polos_observador)

%% Sln sistema
syms L1 L2
% Definir coeficientes de las ecuaciones
    % z^2: 1.0=1
    % z: (1.0*L1 + 1.0*L2 - 0.9003)=- 1.8006
    % z^0: - 0.9008*L1 + 0.0004502*L2 + 1.0*L1*L2 + 4.063e-5=+ 0.00016253
% Definir las ecuaciones
eq1 = @(L1, L2) 1.0 - 1;
eq2 = @(L1, L2) 1.0*L1 + 1.0*L2 - 0.9003 + 1.8006;
eq3 = @(L1, L2) -0.9008*L1 + 0.0004502*L2 + 1.0*L1*L2 + 4.063e-5 - 0.00016253;

% Resolver el sistema de ecuaciones numéricamente
initial_guess = [0, 0]; % Supongamos un valor inicial cercano
sol = fsolve(@(x) [eq1(x(1), x(2)); eq2(x(1), x(2)); eq3(x(1), x(2))], initial_guess);

% Mostrar los valores de L1 y L2 encontrados
disp(['Valor de L1: ' num2str(sol(1))]);
disp(['Valor de L2: ' num2str(sol(2))]);

%% con la misms ec. caract. deseada que el profe
% Definir las ecuaciones
eq1 = @(L1, L2) 1.0 - 1;
eq2 = @(L1, L2) 1.0*L1 + 1.0*L2 - 0.9003 + 1;
eq3 = @(L1, L2) -0.9008*L1 + 0.0004502*L2 + 1.0*L1*L2 + 4.063e-5 - 0.5;

% Resolver el sistema de ecuaciones numéricamente
initial_guess = [1, 1]; % Cambiamos el valor inicial
sol = fsolve(@(x) [eq1(x(1), x(2)); eq2(x(1), x(2)); eq3(x(1), x(2))], initial_guess);

% Mostrar los valores de L1 y L2 encontrados
disp(['Valor de L1 (PROFE): ' num2str(sol(1))]);
disp(['Valor de L2 (PROFE): ' num2str(sol(2))]);

% Por Ackermann
mz=ss(Ap,Bp,C,D,Ts)
[y,t]=step(12*mz,5);

%% Definicion de L por metodo de Ackermann
syms s Ts
Ap_sym = vpa(ilaplace(inv(s*eye(size(A,1))-A)),4)
Bp_sym = vpa(int(Ap_sym,0,Ts)*B,4)

Ts=0.03
t=0.03
Ap=eval(Ap_sym)
Bp=eval(Bp_sym)

% Ap=[exp(-549.7*Ts)*(cosh(546.2*Ts) - 1.001*sinh(546.2*Ts)),              -0.0002674*exp(-549.7*Ts)*sinh(546.2*Ts);
%                   8.233*exp(-549.7*Ts)sinh(546.2*Ts), exp(-549.7*Ts)(cosh(546.2*Ts) + 1.001*sinh(546.2*Ts))]
% 
% Bp=[0.002547*exp(-3.553*Ts) - 0.01502*exp(-1096.0*Ts) + 0.01247;
%       0.06178*exp(-1096.0*Ts) - 19.06*exp(-3.553*Ts) + 19.0]
Bp(2)=0
C=[0 1];
D=0;

mz=ss(Ap,Bp,C,D,Ts)
[y,t]=step(12*mz,5);
syms z L1 L2
Ec=vpa(z*eye(2)-Ap+[L1; L2]*C,4)
Ec=vpa(collect(det(Ec),z),4)

% polinomio deseado
polos_A=eig(Ap)
alpha=2
Polos_obs=alpha*polos_A
Phi_L=poly(Polos_obs)

L=acker(Ap',C',roots(Phi_L))'

t=0:0.03:5;
x_hat=zeros(2,size(t,2));

for i=1:size(t,2)
    x_hat(:,i+1)=((Ap+L*C)*x_hat(:,i)-L*y(i)+Bp*12);
end

% -------------------------------------------------------------------
%% FILTRO KALMAN
% Espacio de estados
A = [-1096 -0.1461; 4497 -2.952];
B = [16.45; 0];
C = [0,1];
D = 0;

% Sistema en espacio de estados
sys = ss(A, B, C, D);

% Tiempo de muestreo
Ts = 0.03;

% Convertir sistema a tiempo discreto
sysd = c2d(sys, Ts);

% Matrices de espacio de estados discretas
Ad = sysd.A;
Bd = sysd.B;
Cd = sysd.C;
Dd = sysd.D;

%% Parámetros del filtro de Kalman
%measurement error matrix
R = cov(y(300:340)); % Covarianza del ruido de medición
Q = [R*10 0;
     0 0.01*10]; % Covarianza del proceso (modelo)
P0 = eye(2); % Covarianza inicial de la estimación del estado
x0 = ones(2, 1); % Estimación inicial del estado

% Inicialización
x_hat = x0;
P = P0;

% Simulación
t = 0:Ts:100;
U = zeros(1, length(t));
U(t >= 10) = 6; % Activar la entrada después de 10 segundos
X = zeros(2, length(t));
Y = zeros(2, length(t));

for i = 1:length(t)
    % Predicción del estado
    x_pred = Ad * x_hat + Bd * U(i);
    P_pred = Ad * P * Ad' + Q;
    
    % Actualización basada en la medición
    K = P_pred * Cd' * inv(Cd * P_pred * Cd' + R);
    x_hat = x_pred + K * (Cd * X(:, i) - Cd * x_pred);
    P = (eye(2) - K * Cd) * P_pred;
    
    % Guardar estado estimado y medido
    X(:, i) = x_hat;
    Y(:, i) = Cd * X(:, i);
    
    % Actualización del estado
    if i < length(t)
        X(:, i+1) = Ad * X(:, i) + Bd * U(i);
    end
end

% Grafica
figure(4);
plot(t, Y(2, :), 'g', 'LineWidth', 2); % Cambio de color a verde y aumento del grosor de línea
hold on; % Mantener la gráfica actual
plot(t, X(2, :), 'm--', 'LineWidth', 1.5); % Cambio de color a magenta y estilo de línea a punteado
xlabel('Tiempo (s)');
ylabel('Velocidad 2');
legend('Medido', 'Estimado');
title('Comparación de velocidad medida y estimada'); % Agregar título a la gráfica
grid on; % Mostrar cuadrícula en la gráfica
