% zad 2
clear; clc; close all;
load('RLW_01_dane.mat')               % x1, x2, x3, y

x1 = double(x1); x2 = double(x2); x3 = double(x3); y = double(y);
N = length(y);

% 1. Poprawny model (wszystkie zmienne)
X = [ones(N,1) x1 x2 x3];
a = (X'*X) \ (X'*y);
y2 = X*a;
blad = max(abs(y2 - y))

% 2. Błędny model (pominięcie x3 - punkty się rozjeżdżają)
X_blad = [ones(N,1) x1 x2];
a_blad = (X_blad'*X_blad) \ (X_blad'*y);
y2_blad = X_blad*a_blad;
blad_zly = max(abs(y2_blad - y))

% Wykresy porównawcze
figure;

subplot(1,2,1);
plot(y, y2, 'o', 'MarkerFaceColor', 'auto'); hold on;
plot([min(y) max(y)], [min(y) max(y)], 'r-', 'LineWidth', 1.5);
grid on;
xlabel('y z danych'); ylabel('y z modelu');
title('Poprawny model (x_1, x_2, x_3)');

subplot(1,2,2);
plot(y, y2_blad, 'o', 'MarkerFaceColor', 'auto'); hold on;
plot([min(y) max(y)], [min(y) max(y)], 'r-', 'LineWidth', 1.5);
grid on;
xlabel('y z danych'); ylabel('y z modelu');
title('Błędny model (bez x_3)');
