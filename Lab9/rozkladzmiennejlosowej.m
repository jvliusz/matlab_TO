%zad 1
clear; clc; close all;
N = 2^16;
mi = [3 -2 0];                     % trzy srednie
sigma = [1/3 2 1];                 % trzy odchylenia
kolor = {'b', 'r', 'g'};
K = 50;

for i = 1:3
    x = randn(N,1)*sigma(i) + mi(i);       % X = X0*sigma + mu (slajd 6)

    [hx, bx] = hist(x, K);                 % histogram (slajd 3)
    dx = bx(2) - bx(1);
    hx = hx/(N*dx);                        % normalizacja do pdf (slajd 4)

    t = mi(i)-4*sigma(i) : sigma(i)/50 : mi(i)+4*sigma(i);
    f = 1/(sigma(i)*sqrt(2*pi))*exp(-(t-mi(i)).^2/(2*sigma(i)^2));   % pdf Gaussa (slajd 6)

    bar(bx, hx, 1, kolor{i}, 'FaceAlpha', 0.3), hold on
    plot(t, f, kolor{i}, 'linewidth', 2)

    % TEST
    m(i) = mean(x);                        % ma byc ~ mi (slajd 5)
    s(i) = std(x);                         % ma byc ~ sigma
end

grid on
legend('', '\mu=3, \sigma=1/3', '', '\mu=-2, \sigma=2', '', '\mu=0, \sigma=1')
m
s
