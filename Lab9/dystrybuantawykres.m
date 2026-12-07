%zad 4
clear; clc; close all;
N = 2^16;
A = 0.4;                              % z warunku pola = 1

u = rand(N,1);                        % wartosci na osi pionowej F (slajd 10)
x = zeros(N,1);
for n = 1:N
    if u(n) < 0.1
        x(n) = -2 + 10*u(n);          % F^-1, pierwszy odcinek
    elseif u(n) < 0.9
        x(n) = -1 + 2.5*(u(n) - 0.1); % F^-1, srodek
    else
        x(n) = 1 + 10*(u(n) - 0.9);   % F^-1, ostatni odcinek
    end
end

[hx, bx] = hist(x, 50);
dx = bx(2) - bx(1);
hx = hx/(N*dx);                       % normalizacja do pdf (slajd 4)

t = -2:0.01:2;
f = zeros(size(t));
for k = 1:length(t)
    if abs(t(k)) < 1
        f(k) = A;
    else
        f(k) = A/4;
    end
end

bar(bx, hx, 1), hold on
plot(t, f, 'r', 'linewidth', 2), grid on

% TEST
m = mean(x)                           % rozklad symetryczny, wiec ~0
