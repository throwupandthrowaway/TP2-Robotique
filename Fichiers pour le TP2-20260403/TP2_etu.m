% L3 Elec/Méca – LU3MEE01
% TP2

clear all
clc

% Paramètres de la communications série
PORT = 13;      % A modifier avec le n° du port COM utilisé

%% 2.1 Prise en main du contrôle des moteurs
% =========================================================================
ID = 3;                                 % ID du moteur terminal
maquette = robot('real',PORT,1000000);  % Connexion aux moteurs


% 2.1.6 : utilisation de la fonction setStepPosition
maquette.setSpeed(ID,100);
pos=[300];
maquette.setStepPosition(ID,pos);

% 2.1.7 : utilisation de la fonction setSpeed
ID = 2;
maquette.setSpeed(ID,100);
pos=[600];
maquette.setStepPosition(ID,pos);

waitforbuttonpress;   

ID = 2;
maquette.setSpeed(ID,100);
pos=[512];
maquette.setStepPosition(ID,pos);
ID = 3;
maquette.setSpeed(ID,100);
pos=[512];
maquette.setStepPosition(ID,pos);
%% 2.2 Caractérisation des actionneurs
% =========================================================================

% 2.2.12 : tracé des positions en fonction du temps
%ID = 3;
%maquette.setSpeed(ID,100);
%pos=[512];
%maquette.setStepPosition(ID,pos);

%offset=512

%position=[pi,0,step2angle(pos,offset)]
%modele=robot('model', [0.5,0.3,0.2]);
%modele.setAngularPosition(position)
%modele.plot(0,'red',0);

offset=512
maquette.setSpeed(ID,100);
maquette.setStepPosition(ID,0);
tic;
Pos=[];
Speed=[];
Tps=[];
k=1;
maquette.setStepPosition(ID,1023)
while maquette.isMoving(ID)     
    Tps(end+1)=toc;
    Pos(end+1)=maquette.getStepPosition(ID);
    Speed(end+1)=maquette.getSpeed(ID);
    k=k+1;
end


%%

vel_diff = [0 diff(Pos) ./ diff(Tps)];


figure()
subplot(2,1,1)
plot(Tps,Pos)
subplot(2,1,2)
plot(Tps,Speed)
hold on
plot(Tps,vel_diff)
legend('motor','matlab')

maquette.setSpeed(ID,100);
maquette.setStepPosition(ID,512);
% 2.2.14 : tracé des vitesses en fonction du temps
%voire 12% À compléter

% 2.2.15 : tracé des positions estimées par différence finie
%voire 12% À compléter

% 2.2.16 : répétabilité des vitesses et positions 
% voire 12
% À compléter

% 2.2.19 : tracé des positions en fonction du temps pour le 1er moteur

ID=1;
offset=512;
maquette.setSpeed(ID,80);
maquette.setStepPosition(ID,100);
tic;
Pos=[];
Speed=[];
Tps=[];
k=1;
maquette.setStepPosition(ID,1000)
while maquette.isMoving(ID)     
    Tps(end+1)=toc;
    Pos(end+1)=maquette.getStepPosition(ID);
    Speed(end+1)=maquette.getSpeed(ID);
    k=k+1;
end

vel_diff = [0 diff(Pos) ./ diff(Tps)];


figure()
subplot(2,1,1)
plot(Tps,Pos)
title('pour M1')
subplot(2,1,2)
plot(Tps,Speed)
hold on
plot(Tps,vel_diff)
legend('motor','matlab')% À compléter
title('Pour M1')
%% 2.3 Maquette du robot 3R plan
% =========================================================================
% À compléter
