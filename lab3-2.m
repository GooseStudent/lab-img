clear; clc; close all;

I = imread('spider.jpg');
if size(I, 3) == 3
    I = rgb2gray(I);
end

L = I;

% Накладываем шум "Соль и перец"
L_noisy = imnoise(L, 'salt & pepper', 0.05);
figure;
imshow(L_noisy);
title('Зашумленное изображение (соль и перец)');

% Расширение границ (зеркальное отражение) для корректной фильтрации
[N, M] = size(L_noisy);
L = double(L_noisy) ./ 255;  
n = 3; m = 3;  
n1 = floor(n/2); m1 = floor(m/2);

% Зеркальное расширение
L1 = padarray(L, [n1 m1], 'symmetric', 'both');

% Инициализируем выходные матрицы
Lout1 = zeros(N + 2*n1, M + 2*m1);
Lout2 = zeros(N + 2*n1, M + 2*m1);
Lout3 = zeros(N + 2*n1, M + 2*m1);
Lout4 = zeros(N + 2*n1, M + 2*m1);
Lout5 = zeros(N + 2*n1, M + 2*m1);
Lout6 = zeros(N + 2*n1, M + 2*m1);
Lout7 = zeros(N + 2*n1, M + 2*m1);
Lout8 = zeros(N + 2*n1, M + 2*m1);
Lout9 = zeros(N + 2*n1, M + 2*m1);

q = 1.5;  
d = 6;    

% Основной цикл по всем пикселям
for i = 1+n1 : N+n1
    for j = 1+m1 : M+m1
        % Извлекаем локальную окрестность (окно) размером n x m
        D = L1(i-n1:i+n1, j-m1:j+m1);
        
        % ---- Контргармоническое среднее (q = 1.5) ----
        num = sum(sum(D .^ (q + 1)));
        den = sum(sum(D .^ q + eps));  % eps, чтобы избежать деления на 0
        Lout1(i, j) = num / den;
        
        % ---- Арифметическое среднее ----
        Lout2(i, j) = mean(D(:));
        
        % ---- Геометрическое среднее ----
        Lout3(i, j) = exp(mean(log(D(:) + eps)));
        
        % ---- Гармоническое среднее ----
        Lout4(i, j) = (n * m) / sum(sum(1 ./ (D + eps)));
        
        % ---- Медианный фильтр ----
        Lout5(i, j) = median(D(:));
        
        % ---- Максимум ----
        Lout6(i, j) = max(D(:));
        
        % ---- Минимум ----
        Lout7(i, j) = min(D(:));
        
        % ---- Срединная точка ----
        Lout8(i, j) = 0.5 * (max(D(:)) + min(D(:)));
        
        % ---- α-усеченное среднее (d = 6) ----
        D_sorted = sort(D(:));
        D_trunc = D_sorted(d/2+1 : end-d/2);
        Lout9(i, j) = mean(D_trunc);
    end
end

% Обрезаем расширенные края
Lout1 = Lout1(1+n1:N+n1, 1+m1:M+m1);
Lout2 = Lout2(1+n1:N+n1, 1+m1:M+m1);
Lout3 = Lout3(1+n1:N+n1, 1+m1:M+m1);
Lout4 = Lout4(1+n1:N+n1, 1+m1:M+m1);
Lout5 = Lout5(1+n1:N+n1, 1+m1:M+m1);
Lout6 = Lout6(1+n1:N+n1, 1+m1:M+m1);
Lout7 = Lout7(1+n1:N+n1, 1+m1:M+m1);
Lout8 = Lout8(1+n1:N+n1, 1+m1:M+m1);
Lout9 = Lout9(1+n1:N+n1, 1+m1:M+m1);

% Переводим результат в uint8 для отображения
Lout1 = uint8(Lout1 * 255);
Lout2 = uint8(Lout2 * 255);
Lout3 = uint8(Lout3 * 255);
Lout4 = uint8(Lout4 * 255);
Lout5 = uint8(Lout5 * 255);
Lout6 = uint8(Lout6 * 255);
Lout7 = uint8(Lout7 * 255);
Lout8 = uint8(Lout8 * 255);
Lout9 = uint8(Lout9 * 255);

% Выводим все результаты
figure;
subplot(3, 3, 1);
imshow(Lout1);
title('Контргармоническое');

subplot(3, 3, 2);
imshow(Lout2);
title('Арифметическое');

subplot(3, 3, 3);
imshow(Lout3);
title('Геометрическое');

subplot(3, 3, 4);
imshow(Lout4);
title('Гармоническое');

subplot(3, 3, 5);
imshow(Lout5);
title('Медианный');

subplot(3, 3, 6);
imshow(Lout6);
title('Максимум');

subplot(3, 3, 7);
imshow(Lout7);
title('Минимум');

subplot(3, 3, 8);
imshow(Lout8);
title('Срединная точка');

subplot(3, 3, 9);
imshow(Lout9);
title('α-усеченное среднее');