%1b
A = [ 0 16 32 48;
      16 0 16 32;
      32 16 0 16;
      48 32 16 0];

h = 1/9 * ones(3,3);

figure(1), imagesc(A), colormap gray, title('Imagine originala');

Af = imfilter(A,h,'conv','circular');
figure(2), imagesc(Af), colormap gray, title('Imagine filtrata');

% c
B = convolutie(A,h);
figure(3), imagesc(B), colormap gray, title('Imagine filtrata folosind functia');
