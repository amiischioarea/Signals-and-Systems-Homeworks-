clc
clear all
close all 

image = imread('peppers.png')
figure(1)
imagesc(image)
title('peppers')

h = 1/256*[1 4 6 4 1; 4 16 24 16 4; 6 24 36 16 4; 6 24 36 24 6; 4 16 24 16 4; 1 4 6 4 1];
figure(2)
conv1 = imfilter(image,h,'conv','circular');
imagesc(conv1)
title('blur gaussian')

h = zeros(9, 9)
for i =1:length(h)
    for j = 1:length(h)
        if(i == j)
            h(i,j) = 1;
        end
    end
end
h = h/9
figure(3)
conv2 = imfilter(image, h, 'conv', 'circular');
imagesc(conv2);
title('motion blur')

h=[1 2 1; 0 0 0; -1 -2 -1];
figure(4)
conv3 = imfilter(image, h, 'conv', 'circular');
imagesc(conv3);
title('filtru sobel')

imageNoisy = imnoise(image, 'salt & pepper')
figure(5)
imagesc(imageNoisy)
title('zgomot')

imwrite(imageNoisy,'photo1_noise.jpg','jpg');