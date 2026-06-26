clear; clc; close all;

I = imread('spider.jpg');

if size(I, 3) == 3
    I = rgb2gray(I);
end

figure;
imshow(I);
title('Исходное изображение');

%% Задание 2: Наложение разных шумов

I_gaussian = imnoise(I, 'gaussian', 0, 0.01);   % гауссовский шум
I_sp = imnoise(I, 'salt & pepper', 0.05);       % соль и перец
I_speckle = imnoise(I, 'speckle', 0.04);        % мультипликативный
I_poisson = imnoise(I, 'poisson');              % пуассоновский

figure;
subplot(2, 2, 1);
imshow(I_gaussian);
title('Гауссовский шум');

subplot(2, 2, 2);
imshow(I_sp);
title('Соль и перец');

subplot(2, 2, 3);
imshow(I_speckle);
title('Мультипликативный');

subplot(2, 2, 4);
imshow(I_poisson);
title('Пуассоновский');

%% Задание 3: Восстановление изображений
J = imnoise(I, 'gaussian', 0, 0.05);
K = filter2(fspecial('average', 3), double(J)) / 255;  
K = uint8(K * 255);
K1 = wiener2(J, [5 5]);
L = medfilt2(J, [3 3]);
figure;
subplot(2, 2, 1);
imshow(J);
title('Зашумленное (gaussian)');

subplot(2, 2, 2);
imshow(K);
title('Усредняющий (3x3)');

subplot(2, 2, 3);
imshow(K1);
title('Винеровский (5x5)');

subplot(2, 2, 4);
imshow(L);
title('Медианный (3x3)');