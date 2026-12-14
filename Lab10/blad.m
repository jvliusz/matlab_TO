%zad 1
clear; clc; close all;
a0 = 2; b0 = 1;                    % prawdziwa prosta y = 2x + 1
Nt = [5 10 20 30 40 50];           % liczby punktow
for i = 1:length(Nt)
    N = Nt(i);
    blad(i) = 0;
    for r = 1:50                   % usrednienie po 50 losowaniach
        x = rand(N,1)*10;
        y = a0*x + b0 + randn(N,1);          % szum o sigma = 1
        X = [x ones(N,1)];                   % macierz X (slajd 4)
        a = (X'*X) \ (X'*y);                  % macierz pseudoodwrotna (slajd 4)
        blad(i) = blad(i) + (abs(a(1) - a0) + abs(a(2) - b0))/50;
    end
end
blad
loglog(Nt, blad, '-o'), grid on
xlabel('N'), ylabel('blad wspolczynnikow')
