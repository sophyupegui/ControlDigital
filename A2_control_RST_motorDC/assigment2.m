%% RST CONTROLLER - ASSIGNMENT 2 CI
% SALOME ESPITIA & SOPHIA UPEGUI

%% MODELO - VELOCIDAD RPM

Tau = 0.18;
K = 0.9085; 
Theta = 0;

NV = K;
DV = [Tau 1];
GsV = tf (NV, DV, 'inputdelay', Theta)
step(GsV)

% DISCRETIZAR
GclV = feedback(GsV,1); %Lazo cerrado

% Criterio de tiempo de establecimiento
tsV = stepinfo(GclV).SettlingTime % tiemplo de establecimiento del step de la ft_lc
TsV = 0.05*tsV % el valor elegido de 0.05*ts<Ts<0.15*ts
GsVD = c2d(GsV,TsV)
step(GsV,GsVD)



%% MODELO - POSICION

NP = 0.9085;
DP = [0.18 1 0];
GsP = tf (NP, DP)
step(GsP)

% DISCRETIZAR
GclP = feedback(GsP,1); %Lazo cerrado
tsP = stepinfo(GclP).SettlingTime % tiemplo de establecimiento del step de la ft_lc
TsP = 0.05*tsP % el valor elegido de 0.05*ts<Ts<0.15*ts
GsPD = c2d(GsP,TsP)
step(GsP,GsPD)





