%zad 4
clear; clc; close all;
load('RnLW_01_dane.mat')           % x, y
x = double(x); y = double(y);

p0 = [7 11 1/365 110];             % poczatkowe A, B, C, D (z zad 3)
p = fminsearch(@(p) zaleznosc(p, x, y), p0)    % minimalizacja bledu (slajd 11)

y2 = p(1) + p(2)*sin(2*pi*p(3)*(x - p(4)));    % model z dopasowanymi parametrami

% TEST
blad = sqrt(mean((y2 - y).^2))

[xs, k] = sort(x);
plot(x, y, '.'), hold on
plot(xs, y2(k), 'r', 'linewidth', 2), grid on
xlabel('x (numer dnia)'), ylabel('y')

function F = zaleznosc(p, x, y)
ym = p(1) + p(2)*sin(2*pi*p(3)*(x - p(4)));   % model (A, B, C, D)
F = sum(abs(y - ym).^2);                      % suma kwadratow bledow (slajd 11)
end
