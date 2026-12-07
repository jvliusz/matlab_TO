%zad 3
clear; clc; close all;
N = 2^16;
Kt = [1 2 5 30];                   % liczby skladnikow w sumie

for i = 1:4
    K = Kt(i);
    y = zeros(N,1);
    for k = 1:K
        y = y + rand(N,1);         % suma K zmiennych rownomiernych
    end

    % wartosci teoretyczne (slajd 7): srednie i wariancje sie dodaja
    mi = K*0.5;
    sigma = sqrt(K/12);            % wariancja rand = 1/12

    [hx, bx] = hist(y, 50);
    dx = bx(2) - bx(1);
    hx = hx/(N*dx);                % normalizacja do pdf (slajd 4)

    t = mi-4*sigma : sigma/50 : mi+4*sigma;
    f = 1/(sigma*sqrt(2*pi))*exp(-(t-mi).^2/(2*sigma^2));   % Gauss (slajd 6)

    subplot(2,2,i)
    bar(bx, hx, 1), hold on
    plot(t, f, 'r', 'linewidth', 2), grid on
    title(['K = ', num2str(K)])
end
