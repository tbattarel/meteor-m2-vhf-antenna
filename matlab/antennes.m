%% 1. Paramètres Physiques
freq_meteor = 137.5e6;      % Fréquence centrale Meteor M2
lambda = 3e8 / freq_meteor; % Longueur d'onde (environ 2.18m)

% Dimensions théoriques de départ
% Un dipole théorique fait lambda/2.
% Un V-Dipole pour 137MHz a des brins d'environ 53.5 cm.
L_brin = 0.535; 
Width_brin = 0.005;         % Diamètre tige alu (5mm)
Angle_V = 120;              % Angle d'ouverture du V (120° est optimal pour le ciel)
%% Tracé théorique sans Toolbox
theta = linspace(0, 2*pi, 360); % Angle de 0 à 360°

% Équation du champ E d'un dipole demi-onde
% E(theta) = cos((pi/2)*cos(theta)) / sin(theta)
Num = cos((pi/2) * cos(theta));
Den = sin(theta);
E_field = abs(Num ./ (Den + 1e-10)); % +1e-10 pour éviter division par zéro

% Tracé Polaire
figure;
polarplot(theta, E_field, 'LineWidth', 2, 'Color', 'r');
title('Diagramme de rayonnement théorique Dipôle \lambda/2');
text(0, 0.5, 'Zone nulle (Axe antenne)', 'HorizontalAlignment', 'center');
%% 3. Analyse de l'impédance
freq_range = 130e6:0.5e6:145e6; % Plage de scan (130 à 145 MHz)

figure('Name', 'Impédance & ROS');
impedance(antenne, freq_range);
% Ce graphe montre la partie Réelle (R) et Imaginaire (X)
% Objectif : À 137.5 MHz, R doit être proche de 50 Ohms, X proche de 0.

