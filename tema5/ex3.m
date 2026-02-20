clc
clear all
close all

n = 0:1:10
u = @(t)(t==0)
x = @(u,n)(4*u(n))
y = zeros(size(n))

for i = 1:length(n)
    if mod(n(i),2) == 0
        y(i) = x(u,n(i)*2)+1/2 * x(u,n(i)-1) + 1/4 * x(u,n(i)-2);
    else 
        y(i) = 0;
    end
end

figure(4)
stem(n,y,'LineWidth',2) 
grid on
axis([0 10 -1 4]) 
xlabel('n') 
ylabel('y[n]')