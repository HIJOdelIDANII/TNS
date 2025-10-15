clear; close all; clc;

% Paramètres
w0 = 0.05 * pi;  % Fréquence angulaire
N = 1e4;         % Nombre d'échantillons
n = 0:N-1;       % Indices des échantillons
P = 5;           % Nombre de coefficients d'autocorrélation (k = 0 à 4)
phi = 2 * pi * rand;  % Une seule phase aléatoire pour tout le signal

% === Génération du signal d(n) = sin(w0*n + phi)
d = sin(w0 * n + phi);  % Signal avec une phase unique

% === Méthode : Autocorrélation avec xcorr
[r, lags] = xcorr(d, P-1);  % Calcule l'autocorrélation avec maxlag = P-1
rd_xcorr = r(lags >= 0);    % Prend seulement les décalages k >= 0
rd_xcorr = rd_xcorr(1:P);   % Tronque à P valeurs

% Normalisation par la puissance à k=0
rd_xcorr = rd_xcorr / rd_xcorr(1);  % Normalisation pour k=0 = 1

% === Affichage des résultats empiriques
disp('Résultats pour P = 5 (méthode xcorr, une réalisation) :');
for k = 0:P-1
    disp(['\hat{r}_d(', num2str(k), ') = ', num2str(rd_xcorr(k+1))]);
end

% === Graphique pour les résultats empiriques
figure('Position', [100 100 600 400], 'Color', 'w');
plot(0:P-1, rd_xcorr, 'b-o', 'LineWidth', 1.5, 'MarkerSize', 6, 'DisplayName', 'xcorr');
hold off;
title('Autocorrélation de d(n) pour P = 5 (avec xcorr)');
xlabel('Décalage k'); ylabel('r_d(k)');
grid on;

drawnow;
