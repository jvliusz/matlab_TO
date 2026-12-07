%zad 2
clear; clc; close all;
N = 2^16;

H1 = randn(N,1)*3 - 1;             % H1(-1,3)
H2 = randn(N,1)*2 + 4;             % H2(4,2)
H3 = randn(N,1)*1 - 2;             % H3(-2,1)
H4 = randn(N,1)*2 - 5;             % H4(-5,2)

O = H1 - H2 + H3 - H4;

% wartosci teoretyczne (slajd 7)
mi0 = -1 - 4 + (-2) - (-5)
sigma0 = sqrt(3^2 + 2^2 + 1^2 + 2^2)

% TEST: z proby (slajd 5)
m = mean(O)
s = std(O)

K = 50;
[hx, bx] = hist(O, K);
dx = bx(2) - bx(1);
hx = hx/(N*dx);                    % normalizacja do pdf (slajd 4)

t = mi0-4*sigma0 : sigma0/50 : mi0+4*sigma0;
f = 1/(sigma0*sqrt(2*pi))*exp(-(t-mi0).^2/(2*sigma0^2));   % pdf Gaussa (slajd 6)

bar(bx, hx, 1), hold on
plot(t, f, 'r', 'linewidth', 2), grid on
