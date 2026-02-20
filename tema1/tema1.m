clc
clear all
close all


%1a
t = -2:0.1:2
y = zeros(size(t))

for i = 1:length(t)
    if(t(i)>= -2 & t(i) < 0)
        y(i) = -t(i)/2;
    elseif(t(i) >= 0 & t(i) <= 2)
        y(i) = t(i)/2;
    end
end

subplot(2,2,1);
plot(t,y);
grid on;
axis tight;
title('1.a');

%1b
t = -10:1:10
y = zeros(size(t))

for i = 1:length(t)
    if(t(i)>= -4 & t(i) < 4)
        y(i) = abs(cos(2*t(i)));
    else
        y(i) = sin(t(i));
    end
end

subplot(2,2,2);
plot(t,y);
grid on;
axis tight;
title('1.b');


%1c
t = 0:0.1:10
y = zeros(size(t))

for i = 1:length(t)
    if(t(i)>= -0 & t(i) <= 10)
        y(i) = 0.5.^(t(i));
    elseif(t(i) >= 0 & t(i) <= 2)
        y(i) = t(i)/2;
    end
end

subplot(2,2,3);
plot(t,y);
grid on;
axis tight;
title('1.c');



%1d
n = 1:5:100
x = zeros(size(n));

for i = 1:length(n)
    x(i) = (1 + 1 ./ n(i)) .^ n(i);
end

subplot(2,2,4);
stem(n,x);
grid on;
axis tight;
title('1.d');

%%
%2
function rezultat = factorial(n)
if n == 1
    rezultat = 1
else
    rezultat = n.*factorial(n-1);
end 

%%
%3
function rezultat=suma(n)
    
    if n==1
        f=1;
    return;
end

rezultat=1/fact(n)+suma(n-1)

%%
%4
function y=f(a)
x(1)=a;
y=3*x(1).^3+2*x(1).^2+x(1);
end
function y=h(b)
x(2)=b;
y=exp(x(2))-2*x(2)+3;
end
a_value=100;
b_value=10;
rezultat=f(a_value)/h(b_value);
fprintf('Rezultatul functiei este: %f\n', rezultat);

%%
%5
A=[-1 2 -3; 5 -1 2; -4 -1 2];
B=[-6; 9; 0]

X=A\B;
x=X(1);
y=X(2);
z=X(3);

fprintf('x = %.0f\n', x);
fprintf('y = %.0f\n', y);
fprintf('z = %.0f\n', z);