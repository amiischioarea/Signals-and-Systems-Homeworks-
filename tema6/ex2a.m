clc
clear
close all

N = 64
M = 1000
n = 0:N+M-1
xp = sin(2*pi*n/64)  

A = 1
x = xp + A * rand(1, length(n))
f = autocorr_2(x, N, M)

figure(1)
subplot(2,1,1)
stem(x(1:N))
title("Semnal cu zgomot, A = 1")
grid on

subplot(2,1,2)
stem(f)
title("Autocorelatie pentru A = 1")
grid on

A = 3;
x = xp + A * rand(1, length(n));
f = autocorr_2(x, N, M);

figure(2)
subplot(2,1,1)
stem(x(1:N))
title("Semnal cu zgomot, A = 3")
grid on

subplot(2,1,2)
stem(f)
title("Autocorelatie pentru A = 3")
grid on
