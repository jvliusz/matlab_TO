clear; clc; close all;

N = 11;                     
xk = linspace(-5, 5, N);      
yk = f(xk);

x = -5:0.01:5;
y0 = f(x);

y1 = interpolacja(xk, yk, x, 1);   
y2 = interpolacja(xk, yk, x, 2);   
y3 = interpolacja(xk, yk, x, 3);   


test = [max(abs(interpolacja(xk, yk, xk, 1) - yk)), ...
    max(abs(interpolacja(xk, yk, xk, 2) - yk)), ...
    max(abs(interpolacja(xk, yk, xk, 3) - yk))]


blad = [max(abs(y1 - y0)), max(abs(y2 - y0)), max(abs(y3 - y0))]

subplot(3,1,1)
plot(x, y1, 'r', xk, yk, 'go'), grid on
title('szereg kardynalny')
subplot(3,1,2)
plot(x, y2, 'r', xk, yk, 'go'), grid on
title('funkcje sklejane 1 stopnia')
subplot(3,1,3)
plot(x, y3, 'r', xk, yk, 'go'), grid on
title('funkcje sklejane 0 stopnia')

function y = interpolacja(xk, yk, x, typ)
d = xk(2) - xk(1);                 
y = zeros(size(x));
for k = 1:length(xk)
    u = (x - xk(k))/d;             
    if typ == 1
        b = sinc_k(u);             
    elseif typ == 2
        b = max(0, 1 - abs(u));    
    else
        b = double(abs(u) < 0.5);  
        b(abs(u) == 0.5) = 0.5;
    end
    y = y + b*yk(k);               
end
end

function y = sinc_k(u)
y = ones(size(u));                 
n = (u ~= 0);
y(n) = sin(pi*u(n))./(pi*u(n));    
end
