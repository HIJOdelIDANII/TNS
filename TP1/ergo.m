clear; close all; clc;

% Paramètres
w0 = 0.05 * pi;  % Fréquence angulaire
N = 1e4;         % Nombre d'échantillons
n = 1:N;         % Indices de 1 à N (car la somme commence à i=1)
phi = 2 * pi * rand;  % Phase aléatoire unique

% === Génération du signal d(n) = sin(n*w0 + phi)
d = sin(w0 * n + phi);

% === Calcul de la moyenne d'échantillons m_ech(n)
m_ech = zeros(1, N);
sum_d = 0;
for i = 1:N
    sum_d = sum_d + d(i);
    m_ech(i) = sum_d / i;
end

% === Affichage des résultats
disp(['Premières valeurs de m_ech : ', num2str(m_ech(1:5))]);
disp(['Dernières valeurs de m_ech : ', num2str(m_ech(N-4:N))]);

% === AFFICHAGE ===
figure('Position', [100 100 800 600], 'Color', 'w'); % Taille unique pour une figure
plot(n, m_ech, 'b-', 'LineWidth', 1.5); hold on;
plot(xlim, [0 0], 'k--'); % Ligne à 0
ylim([-1.5 1.5]); % Axe des ordonnées avec valeurs positives et négatives
title('Moyenne d''échantillons m_{ech}(n)'); xlabel('n'); ylabel('m_{ech}(n)');
grid on;

drawnow;
pause(5); % Garde la figure ouverte
