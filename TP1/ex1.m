clear all;
close all;
w0 = 0.05*pi;
Nrea = 1000;
N = 10e3;
n = (1:N)*w0;
Dmat = zeros(Nrea, length(n));
for i = 1:Nrea
   phi = 2*pi*rand(1, length(n));
   Dmat(i,:) = sin(n + phi);
end
moyD = mean(Dmat);

% Affichage de l'histogramme
figure;
hist(moyD, 100);
title(sprintf('Histogramme de la moyenne - Nrea=%d', Nrea));
xlabel('Valeur de la moyenne');
ylabel('Fréquence');
grid on;

% Affichage des statistiques
fprintf('Statistiques:\n');
fprintf('  Moyenne: %.6f\n', mean(moyD));
fprintf('  Écart-type: %.6f\n', std(moyD));
fprintf('  Min: %.6f, Max: %.6f\n', min(moyD), max(moyD));
