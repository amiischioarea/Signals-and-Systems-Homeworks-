figure
image = imread('peppers.png')
subplot(3, 1, 1)
imshow(image)

image_gray = rgb2gray(image)
subplot(3,1,2)
imshow(image_gray)