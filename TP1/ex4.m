clear; close all; clc;
pkg load signal; % Nécessaire pour xcorr dans Octave

% Paramètres
w0 = 0.05 * pi; N = 1e4; n = 0:N-1; P = 5; phi = 2 * pi * rand;

% === Génération du signal d(n) = sin(w0*n + phi)
d = sin(w0 * n + phi);

% === Méthode : Autocorrélation avec xcorr
[r, lags] = xcorr(d, P-1);
rd_xcorr = r(lags >= 0);
rd_xcorr = rd_xcorr(1:P);
rd_xcorr = rd_xcorr / rd_xcorr(1); % Normalisation par la valeur à k=0

% Vérification des données
disp(['Résultats pour P = 5 (méthode xcorr) :']);
for k = 0:P-1
    disp(['\hat{r}_d(', num2str(k), ') = ', num2str(rd_xcorr(k+1))]);
end

% === AFFICHAGE ===
figure('Position', [100 100 1500 800], 'Color', 'w');
subplot(2,3,1); hist(rd_xcorr, 50); hold on; plot([1 1], ylim, '--r', 'LineWidth', 1.5); hold off;
title('Autocorrélation - Histogramme'); xlabel('\hat{r}_d(k)'); ylabel('Fréq.'); grid on;
subplot(2,3,2);
plot(0:P-1, rd_xcorr, 'b.'); hold on; plot(xlim, [1 1], 'k--');
title('Autocorrélation \hat{r}_d(k)'); xlabel('k'); ylabel('\hat{r}_d(k)'); grid on;
subplot(2,3,3); hist(rd_xcorr, 50); hold on; plot([1 1], ylim, '--r', 'LineWidth', 1.5); hold off;
title('Autocorrélation - Histogramme (répété)'); xlabel('\hat{r}_d(k)'); ylabel('Fréq.'); grid on;
subplot(2,3,4); hist(rd_xcorr, 50); hold on; plot([1 1], ylim, '--r', 'LineWidth', 1.5); hold off;
title('Autocorrélation - Histogramme (répété)'); xlabel('\hat{r}_d(k)'); ylabel('Fréq.'); grid on;
subplot(2,3,5);
plot(0:P-1, rd_xcorr, 'b.'); hold on; plot(xlim, [1 1], 'k--');
title('Autocorrélation \hat{r}_d(k) (répété)'); xlabel('k'); ylabel('\hat{r}_d(k)'); grid on;
subplot(2,3,6);
plot(0:P-1, rd_xcorr, 'b.'); hold on; plot(xlim, [1 1], 'k--');
title('Autocorrélation \hat{r}_d(k) (répété)'); xlabel('k'); ylabel('\hat{r}_d(k)'); grid on;

drawnow;
pause(5); % Garde la figure ouverte
