n = -5:1:5;
u = @(t)(t>=0);
x = @(u,n)(u(n) - u(n-1));

y_a = @(u,n)(2*x(u,n));
y_b = @(u,n)(x(u,n).*(2*n-1));
y_c = @(u,n)(x(u,n).*(-2+2*(-1).^n));

figure
subplot(3,1,1)
stem(n,y_a(u,n),'LineWidth',2)
grid on
axis([-5 5 0 3])
xlabel('n')
ylabel('y(t)')
title('a');

subplot(3,1,2)
stem(n,y_b(u,n),'LineWidth',2) 
grid on
axis([-5 5 -1 3])
xlabel('n')
ylabel('y(t)')
title('b')

subplot(3,1,3)
stem(n,y_c(u,n),'LineWidth',2) 
grid on
axis([-5 5 -4 0]) 
xlabel('n') 
ylabel('y(t)')
title('c');