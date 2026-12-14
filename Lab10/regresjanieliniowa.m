%zad 3
clear; clc; close all;
load('RnLW_01_dane.mat')           % x, y

x = double(x); y = double(y);      % typy calkowite -> double
N = length(y);

g1 = cos(2*pi/365*x);              % g1(x)
g2 = sin(2*pi/365*x);              % g2(x)

X = [ones(N,1) g1 g2];             % macierz X (slajd 8)
a = (X'*X) \ (X'*y)                % macierz pseudoodwrotna (slajd 8)

y2 = X*a;                          % wartosci z modelu

% TEST
blad = max(abs(y2 - y))

[xs, k] = sort(x);                 % sortowanie, zeby linia byla ciagla
plot(x, y, '.'), hold on
plot(xs, y2(k), 'r', 'linewidth', 2), grid on
xlabel('x (numer dnia)'), ylabel('y')
