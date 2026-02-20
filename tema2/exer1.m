%1a
t = -15:0.1:15
for i = 1:length(t)

if t(i)<0 && t(i)>=-4
    x1(i)=-t(i)-2;
elseif t(i)>=0 && t(i)<=4
    x1(i)=-t(i)+2;
else
   x1(i)=0;
end
end

figure(1);
plot(t, x1)
grid on
xlabel('t');
ylabel('Amplitudine');
title('Grafic semnal x1');

figure (2);
subplot(2,2,1);
plot((t-1),x1); 
grid on
title("Semnal x1(t)");

subplot(2,2,2);
plot((t+1), x1)
grid on
title('Semnal x1(t+1)');

subplot(2,2,3);
plot((2*t),x1);
grid on
title ('Semnal x1(2*t)');

subplot(2,2,4);
plot((t/2),x1)
grid on;
title('Semnal(x1(t))/2');

%%
%1b
n = -15:1:15
for i = 1:length(n)

    if n(i)>=4 && n(i)<=0
        x2(i) = n(i)/2+1;
    elseif n(i)>0 && n(i)<=4
        x2(i)=-n(i)/2+1;
    else
        x2(i)=0;
    end
end

figure(1);
stem(n, x2)
grid on
xlabel('n');
ylabel('Amplitudine');
title('Grafic semnal x2');

figure;
subplot(2,2,1);
stem((n-1),x2)
grid on
title("Semnal x2[n]");

subplot(2,2,2);
stem((n+1), x2); 
grid on 
title('Semnal x2[n+1]');

subplot(2,2,3);
stem((2*n),x2)
grid on
title ('Semnal x2[2*n]');

subplot(2,2,4);
stem((n/2),x2); 
grid on;
title('Semnal x2 [2n]');

%%
%2