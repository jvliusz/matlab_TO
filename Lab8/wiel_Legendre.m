clear; clc; close all;
N = 4;
a = wiel_Legendre(N)
x = -1:0.001:1;
y1 = polyval(a, x);

q = 1;
for i = 1:N
    q = conv(q, [1 0 -1]);       % (x^2 - 1)^N
end
for i = 1:N
    m = length(q) - 1;
    q = (m:-1:1).*q(1:end-1);        % N-ta pochodna (slajd 22, W02)
end
y2 = polyval(q, x)/(2^N*factorial(N));

test = max(abs(y1 - y2))
plot(x, y2, 'r')
grid on
function a = wiel_Legendre(N)
L0 = 1;
if N == 0
    a = L0;
    return
end
L1 = [1 0];
for n = 1:N-1
    L2 = (2*n+1)/(n+1)*[L1 0] - n/(n+1)*[0 0 L0];
    L0 = L1;
    L1 = L2;
end
a = L1;
end
