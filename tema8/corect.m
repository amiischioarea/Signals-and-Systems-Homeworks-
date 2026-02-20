image = imread('peppers.png');
figure(1)
imagesc(image)
title('peppers.png');

h = 1/256 * [1 4 6 4 1; 4 16 24 16 4; 6 24 36 24 6; 4 16 24 16 4; 1 4 6 4 1];
conv1 = imfilter(image,h,'conv','circular');
figure(2)
imagesc(conv1) 
title('peppers.png + Blur Gaussian');


h = zeros(9,9);
    for i = 1:length(h)
        for j = 1:length(h)
            if(i==j)
            h(i,j) = 1;
            end
        end
    end
h = h/9;


conv2 = imfilter(image,h,'conv','circular');
figure(3) 
imagesc(conv2) 
title('peppers.png + Motion blur');

h = [2 -1 -1; -1 2 -1; -1 -1 2];
conv3 = imfilter(image,h,'conv','circular');
figure(4), imagesc(conv3), title('peppers.png + sharpening');


imageNoisy = imnoise(image,'salt & pepper');
figure(5), imagesc(imageNoisy), title('peppers.png + noise');


imwrite(imageNoisy,'photo1_noise.jpg','jpg');


h = 1/9 * [1 1 1; 1, 1, 1; 1, 1, 1];
image = imfilter(imageNoisy,h,'conv','circular');
figure(6), imagesc(image), title('peppers.png + noise + filtru');


