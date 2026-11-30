clear; clc; close all;

N = 11;                       % liczba wezlow (taka sama dla wszystkich metod)
xk = linspace(-5, 5, N);
yk = f(xk);

x = -5:0.01:5;
y0 = f(x);

y1 = lagrange(xk, yk, x);          % Lagrange (slajd 4)
y2 = interpolacja(xk, yk, x, 1);   % sinc (slajd 5)
y3 = interpolacja(xk, yk, x, 2);   % sklejane 1 st. (slajd 7)
y4 = interpolacja(xk, yk, x, 3);   % sklejane 0 st. (tablica)

% porownanie: blad maksymalny i sredni
Y = [y1; y2; y3; y4];
maks = max(abs(Y - y0), [], 2);
sred = mean(abs(Y - y0), 2);
nazwy = {'Lagrange'; 'sinc'; 'sklejane 1 st.'; 'sklejane 0 st.'};
tabela = table(nazwy, maks, sred)

subplot(2,1,1)
plot(x, y0, 'k', x, y1, x, y2, x, y3, x, y4, xk, yk, 'ko'), grid on
legend('funkcja', 'Lagrange', 'sinc', 'sklejane 1', 'sklejane 0', 'wezly')
title('porownanie metod')
subplot(2,1,2)
plot(x, abs(Y - y0)), grid on
legend('Lagrange', 'sinc', 'sklejane 1', 'sklejane 0')
title('blad bezwzgledny')

function y = lagrange(xk, yk, x)
y = zeros(size(x));
for k = 1:length(xk)
    p = ones(size(x));
    for m = 1:length(xk)
        if m ~= k
            p = p.*(x - xk(m))/(xk(k) - xk(m));   % czynnik iloczynu (slajd 4)
        end
    end
    y = y + p*yk(k);                              % suma P_k(x)*y_k (slajd 4)
end
end

function y = interpolacja(xk, yk, x, typ)
d = xk(2) - xk(1);                 % d = const (slajdy 5, 7)
y = zeros(size(x));
for k = 1:length(xk)
    u = (x - xk(k))/d;             % (x - x_k)/d
    if typ == 1
        b = sinc_k(u);             % sinc (slajd 5)
    elseif typ == 2
        b = max(0, 1 - abs(u));    % lambda (slajd 7)
    else
        b = double(abs(u) < 0.5);  % prostokat (tablica)
        b(abs(u) == 0.5) = 0.5;
    end
    y = y + b*yk(k);               % suma B_k(x)*y_k (slajd 3)
end
end

function y = sinc_k(u)
y = ones(size(u));                 % sinc(0) = 1 (slajd 5)
n = (u ~= 0);
y(n) = sin(pi*u(n))./(pi*u(n));    % sin(pi*x)/(pi*x) (slajdy 5, 6)
end

% Wszystkie metody w węzłach dają błąd zero, ale między węzłami różnią się: Lagrange oscyluje przy brzegach (zjawisko Rungego), więc dla większego N błąd rośnie. 
% Funkcje sklejane 1. stopnia są stabilne i błąd maleje z N, a 0. 
% stopnia daje schodki i największy błąd. 
% Sinc daje gładką krzywą, ale gorzej wypada przy brzegach.
% Dla równoodległych węzłów najbezpieczniejsze są funkcje sklejane.
