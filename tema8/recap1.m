clc
clear all
close all

image = imread('peppers.png')
figure(1)
imagesc(image)
title(' peppers ')

h = [1 1 1; 0 0 0; -1 -1 -1]
conv1 = imfilter(image, h, 'conv', 'circular')
figure(2)
imagesc(conv1)
title('filtru')

imageNoisy = imnoise(image, 'salt & pepper')
figure(3)
imagesc(imageNoisy)

imwrite(imageNoisy, 'photo1_noise.jpg', 'jpg')

h = 1/9 *[1 1 1; 1 1 1; 1 1 1]
conv2 = imfilter(imageNoisy, h, 'conv', 'circular')
imagesc(conv2)