clear; clc; close all;

N = 5;                        
xk = linspace(-5, 5, N);
yk = f(xk);

for k = 1:N
    A(:, k) = xk(:).^(N - k);
end
a = A \ yk(:);

x = -5:0.01:5;
y0 = f(x);
y_lag = lagrange(xk, yk, x);

blad_wezly = max(abs(polyval(a, xk) - yk))
blad = max(abs(y_lag - y0))

plot(x, y_lag, 'r', xk, yk, 'go')
grid on
legend('Lagrange', 'wezly')

function y = lagrange(xk, yk, x)
N = length(xk);
y = zeros(size(x));
for k = 1:N
    p = ones(size(x));
    for m = 1:N
        if m ~= k
            p = p.*(x - xk(m))/(xk(k) - xk(m));  
        end
    end
    y = y + p*yk(k);                            
end
end
%zad1
