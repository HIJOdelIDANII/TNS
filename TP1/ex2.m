clear all;
close all;

% Paramètres
w0 = 0.05*pi;
Nrea = 1000;
N = 10e3;
n = (1:N)*w0;

%% PARTIE 1: phi ~ U([0, 2*pi]) - CAS ORIGINAL
fprintf('=== CAS 1: phi ~ U([0, 2*pi]) ===\n');

% Initialisation
Dmat1 = zeros(Nrea, length(n));

% Génération des réalisations
for i = 1:Nrea
    phi = 2*pi*rand(1, length(n));
    Dmat1(i,:) = sin(n + phi);
end

% Calcul de la moyenne et puissance
moyD1 = mean(Dmat1);
puissance1 = mean(Dmat1.^2);

% Statistiques
moy_emp1 = mean(moyD1);
moy_theo1 = 0;  % E[sin(n*w0 + phi)] pour phi ~ U([0, 2*pi])

puiss_emp1 = mean(puissance1);
puiss_theo1 = 0.5;  % E[sin^2(n*w0 + phi)] = 1/2

fprintf('Moyenne statistique:\n');
fprintf('  Empirique: %.6f\n', moy_emp1);
fprintf('  Theorique: %.6f\n\n', moy_theo1);

fprintf('Puissance moyenne instantanee:\n');
fprintf('  Empirique: %.6f\n', puiss_emp1);
fprintf('  Theorique: %.6f\n\n', puiss_theo1);

%% PARTIE 2: phi ~ U([0, pi/4]) - CAS MODIFIE
fprintf('=== CAS 2: phi ~ U([0, pi/4]) ===\n');

% Initialisation
Dmat2 = zeros(Nrea, length(n));

% Génération des réalisations avec phi ~ U([0, pi/4])
for i = 1:Nrea
    phi = (pi/4)*rand(1, length(n));  % phi ~ U([0, pi/4])
    Dmat2(i,:) = sin(n + phi);
end

% Calcul de la moyenne et puissance
moyD2 = mean(Dmat2);
puissance2 = mean(Dmat2.^2);

% Statistiques
moy_emp2 = mean(moyD2);
% Valeur théorique: E[sin(n*w0 + phi)] pour phi ~ U([0, pi/4])
% = (4/pi) * integral_0^(pi/4) sin(n*w0 + phi) d(phi)
% = (4/pi) * [-cos(n*w0 + phi)]_0^(pi/4)
% = (4/pi) * [-cos(n*w0 + pi/4) + cos(n*w0)]
% En moyenne sur n, cela ne s'annule PAS comme avec U([0, 2*pi])

puiss_emp2 = mean(puissance2);
% Valeur théorique: E[sin^2(n*w0 + phi)]
% = (4/pi) * integral_0^(pi/4) sin^2(n*w0 + phi) d(phi)

fprintf('Moyenne statistique:\n');
fprintf('  Empirique: %.6f\n', moy_emp2);
fprintf('  Theorique: NON NULLE (depend de n)\n\n');

fprintf('Puissance moyenne instantanee:\n');
fprintf('  Empirique: %.6f\n', puiss_emp2);
fprintf('  Theorique: ~ %.6f\n\n', puiss_theo1);

%% AFFICHAGE GRAPHIQUE
figure('Position', [100, 100, 1400, 900]);

% Subplot 1: Histogramme moyenne statistique - Cas 1
subplot(2, 3, 1);
hist(moyD1, 50);
hold on;
ylim_vals = ylim;
plot([moy_theo1 moy_theo1], ylim_vals, 'r--', 'LineWidth', 2);
title('Moyenne: phi ~ U([0, 2\pi])', 'FontSize', 11);
xlabel('m_d(n)');
ylabel('Frequence');
grid on;

% Subplot 2: Histogramme moyenne statistique - Cas 2
subplot(2, 3, 2);
hist(moyD2, 50);
hold on;
ylim_vals = ylim;
plot([moy_emp2 moy_emp2], ylim_vals, 'r--', 'LineWidth', 2);
title('Moyenne: phi ~ U([0, \pi/4])', 'FontSize', 11);
xlabel('m_d(n)');
ylabel('Frequence');
grid on;

% Subplot 3: Comparaison des moyennes
subplot(2, 3, 3);
plot(n(1:100:end), moyD1(1:100:end), 'b.', 'MarkerSize', 8);
hold on;
plot(n(1:100:end), moyD2(1:100:end), 'r.', 'MarkerSize', 8);
ylim_vals = ylim;
plot([n(1) n(end)], [0 0], 'k--', 'LineWidth', 1);
title('Moyenne statistique vs n', 'FontSize', 11);
xlabel('n');
ylabel('m_d(n)');
legend('phi ~ U([0, 2\pi])', 'phi ~ U([0, \pi/4])');
grid on;

% Subplot 4: Histogramme puissance - Cas 1
subplot(2, 3, 4);
hist(puissance1, 50);
hold on;
ylim_vals = ylim;
plot([puiss_theo1 puiss_theo1], ylim_vals, 'r--', 'LineWidth', 2);
title('Puissance: phi ~ U([0, 2\pi])', 'FontSize', 11);
xlabel('P_d(n)');
ylabel('Frequence');
grid on;

% Subplot 5: Histogramme puissance - Cas 2
subplot(2, 3, 5);
hist(puissance2, 50);
hold on;
ylim_vals = ylim;
plot([puiss_emp2 puiss_emp2], ylim_vals, 'r--', 'LineWidth', 2);
title('Puissance: phi ~ U([0, \pi/4])', 'FontSize', 11);
xlabel('P_d(n)');
ylabel('Frequence');
grid on;

% Subplot 6: Comparaison des puissances
subplot(2, 3, 6);
plot(n(1:100:end), puissance1(1:100:end), 'b.', 'MarkerSize', 8);
hold on;
plot(n(1:100:end), puissance2(1:100:end), 'r.', 'MarkerSize', 8);
ylim_vals = ylim;
plot([n(1) n(end)], [0.5 0.5], 'k--', 'LineWidth', 1);
title('Puissance moyenne vs n', 'FontSize', 11);
xlabel('n');
ylabel('P_d(n)');
legend('phi ~ U([0, 2\pi])', 'phi ~ U([0, \pi/4])');
grid on;

%% REMARQUES ET INTERPRETATION
fprintf('=== REMARQUES ===\n');
fprintf('1. MOYENNE STATISTIQUE:\n');
fprintf('   - Cas phi ~ U([0, 2*pi]): moyenne proche de 0 (signal centre)\n');
fprintf('   - Cas phi ~ U([0, pi/4]): moyenne NON NULLE et positive\n');
fprintf('   => La phase limitee introduit un BIAIS dans l''estimation\n\n');

fprintf('2. PUISSANCE MOYENNE:\n');
fprintf('   - Les deux cas donnent une puissance similaire (~0.5)\n');
fprintf('   - Ceci est coherent car sin^2 a une valeur moyenne de 1/2\n');
fprintf('   - La puissance depend moins de la distribution de phi\n\n');

fprintf('3. INTERPRETATION THEORIQUE:\n');
fprintf('   - Pour phi ~ U([0, 2*pi]): toutes les phases equiprobables\n');
fprintf('     => E[sin(n*w0 + phi)] = 0 (integrale sur periode complete)\n');
fprintf('   - Pour phi ~ U([0, pi/4]): phases limitees au 1er quadrant\n');
fprintf('     => E[sin(n*w0 + phi)] != 0 (valeurs positives favorisees)\n\n');

% Attendre que l'utilisateur appuie sur une touche
fprintf('Appuyez sur une touche pour fermer...\n');
pause;
