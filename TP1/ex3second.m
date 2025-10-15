clear; close all; clc;

% Paramètres
mv = 1/3; sigma_v = sqrt(0.01); Nrea = 5000; N = 1e4; n = 0:N-1;

% === Bruit gaussien v(n) ~ N(mv, sigma_v^2)
V = zeros(Nrea, N); % Initialisation
for i = 1:Nrea
    V(i,:) = sigma_v * randn(1, N) + mv; % Une réalisation par ligne
end
moyV = mean(V); % Moyenne sur réalisations pour chaque n (1xN)
puissV = mean(V.^2); % Puissance sur réalisations pour chaque n (1xN)

% Moyennes globales (sur n)
moy_emp = mean(moyV); % Devrait être proche de mv = 1/3
puiss_emp = mean(puissV); % Devrait être proche de sigma_v^2 + mv^2 = 0.01 + (1/3)^2

% Vérification des données
disp(['Moyenne empirique globale : ', num2str(moy_emp), ' (théorique : ', num2str(1/3), ')']);
disp(['Puissance empirique globale : ', num2str(puiss_emp), ' (théorique : ', num2str(0.01 + (1/3)^2), ')']);
disp(['Taille de moyV : ', num2str(size(moyV))]);
disp(['Premières valeurs de moyV : ', num2str(moyV(1:5))]);

% === AFFICHAGE ===
figure('Position',[100 100 1500 800],'Color','w');
subplot(2,3,1); hist(moyV,50); hold on; plot([1/3 1/3], ylim, '--r', 'LineWidth', 1.5); hold off;
title('Bruit gaussien - Moyenne'); xlabel('m_v(n)'); ylabel('Fréq.'); grid on;
subplot(2,3,2);
plot(n(1:100:end), moyV(1:100:end), 'b.'); hold on;
plot(xlim, [1/3 1/3], 'k--');
title('Moyenne m_v(n)'); xlabel('n'); ylabel('m_v(n)'); grid on;
subplot(2,3,4); hist(puissV,50); hold on; plot([0.01 + (1/3)^2 0.01 + (1/3)^2], ylim, '--r', 'LineWidth', 1.5); hold off;
title('Bruit gaussien - Puissance'); xlabel('P_v(n)'); ylabel('Fréq.'); grid on;
subplot(2,3,5);
plot(n(1:100:end), puissV(1:100:end), 'b.'); hold on;
plot(xlim, [0.01 + (1/3)^2 0.01 + (1/3)^2], 'k--');
title('Puissance P_v(n)'); xlabel('n'); ylabel('P_v(n)'); grid on;



drawnow;
