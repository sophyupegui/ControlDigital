clear all
clc
%% Velocidad
Gsv = tf([3.04],[1 4])
Gsvlc = feedback(Gsv,1);
tsv = 0.556;
Tsv_min = 0.05*tsv;
Tsv_max = 0.15*tsv;
Gzv = c2d(Gsv,Tsv_min)
step(Gsv,Gzv)
p1=exp(-0.018448/0.18);

%% Posicion
Gsp = tf([3.04],[1 4 0])
Gsplc = feedback(Gsp,1);
tsp = 4.25;
Tsp_min = 0.05*tsp;
Tsp_max = 0.15*tsp;
Gzp = c2d(Gsp,Tsp_min)
step(Gsp,Gzp,10)