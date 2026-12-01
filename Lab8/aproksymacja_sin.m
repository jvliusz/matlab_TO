clear; clc; close all;

f0 = 1; p = 0.5;
x = -1:0.001:1;
y0 = sin(2*pi*f0*x + p);          % sin mozna zmienic na cos

Kmax = 15;
for K = 1:Kmax
    % wezly: zera C_K (slajd 24) i wartosci funkcji w nich
    for k = 1:K
        tk(k) = cos(pi*(k - 0.5)/K);
        yk(k) = sin(2*pi*f0*tk(k) + p);     % tu tez zamien na cos wtedy
    end

    % wspolczynniki c_N (slajd 25)
    for N = 0:K-1
        s = 0;
        for k = 1:K
            s = s + yk(k)*polyval(wiel_Czeby(N), tk(k));
        end
        if N == 0
            b(N+1) = s/K;
        else
            b(N+1) = 2*s/K;
        end
    end

    % aproksymacja (slajd 26)
    y = zeros(size(x));
    for N = 0:K-1
        y = y + b(N+1)*polyval(wiel_Czeby(N), x);
    end

    blad(K) = max(abs(y - y0));
end

blad
semilogy(1:Kmax, blad, '-o') 
grid on

function a = wiel_Czeby(N)
poprz = 1;
biez = [1 0];
if N == 0, a = poprz; return, end
for n = 1:N-1
    nast = 2*[biez 0] - [0 0 poprz];
    poprz = biez;
    biez = nast;
end
a = biez;
end
