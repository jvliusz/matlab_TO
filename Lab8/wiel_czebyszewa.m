clear; clc; close all;

N = 6;
a = wiel_Czeby(N)                 

x = -1:0.001:1;
y1 = polyval(a, x);                
y2 = cos(N*acos(x));             

test = max(abs(y1 - y2))

plot(x, y2, 'r') 
grid on

function a = wiel_Czeby(N)
C0 = 1;                        
if N == 0 
    a = C0; 
    return
end
C1 = [1 0];                    
for n = 1:N-1
    C2 = 2*[C1 0] - [0 0 C0];
    C0 = C1;
    C1 = C2;
end
a = C1;
end
