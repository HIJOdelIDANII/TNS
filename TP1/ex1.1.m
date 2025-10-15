w0 = 0.05*pi;
Nrea_values = [10, 100, 1000];
N = 10e3;
n = (1:N)*w0;
couleurs = {'b', 'g', 'r'};
figure('Position', [100, 100, 900, 600]);
hold on;
for idx = 1:length(Nrea_values)
    Nrea = Nrea_values(idx);
    Dmat = zeros(Nrea, length(n));
    for i = 1:Nrea
        phi = 2*pi*rand(1, length(n));
        Dmat(i,:) = sin(n + phi);
    end
    moyD = mean(Dmat);
    [counts, centers] = hist(moyD, 50);
    counts_normalized = counts / (sum(counts) * (centers(2) - centers(1)));
    plot(centers, counts_normalized, couleurs{idx}, 'LineWidth', 2, ...
         'DisplayName', sprintf('Nrea = %d', Nrea));
end
ylim_vals = ylim;
plot([0 0], ylim_vals, 'k--', 'LineWidth', 2, 'DisplayName', 'Theorique (0)');
title('Histogrammes de la moyenne statistique pour differentes valeurs de Nrea', 'FontSize', 13);
xlabel('Valeur de m_d(n)', 'FontSize', 11);
ylabel('Densite de probabilite', 'FontSize', 11);
legend('Location', 'best');
grid on;
hold off;
fprintf('\nAppuyez sur une touche pour fermer...\n');
pause;
