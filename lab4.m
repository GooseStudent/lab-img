clear; clc; close all;

I = imread('spider.jpg'); 
if size(I, 3) == 3
    I = rgb2gray(I);
end
I = im2double(I);  

figure;
imshow(I);
title('Исходное изображение');

% Фурье-преобразование и отображение спектра
F = fft2(I);          % прямое преобразование Фурье
Fc = fftshift(F);     % смещение нулевой частоты в центр
S = abs(Fc);          % модуль спектра
S_log = log(1 + S);   % логарифмическое преобразование для улучшения видимости

figure;
subplot(1, 2, 1);
imshow(S, []);
title('Спектр (без логарифма)');

subplot(1, 2, 2);
imshow(S_log, []);
title('Спектр (логарифмическое масштабирование)');

% Создание передаточных характеристик фильтров
[M, N] = size(I);  

% Координатные сетки для частотной области
u = -N/2 : N/2 - 1;
v = -M/2 : M/2 - 1;
[U, V] = meshgrid(u, v);

% Расстояние от центра (нулевой частоты)
D = sqrt(U.^2 + V.^2);

% Параметры фильтров (подбирай их для своего изображения)
D0 = 30;  % частота среза (чем меньше, тем сильнее размытие)

% Идеальный фильтр низких частот (ИФНЧ)
H_ideal = double(D <= D0);

% Фильтр Баттерворта (порядок n = 2)
n = 2;
H_butterworth = 1 ./ (1 + (D ./ D0).^(2 * n));

% Фильтр Гаусса
H_gaussian = exp(-(D.^2) ./ (2 * D0^2));

% Отображение передаточных характеристик
figure;
subplot(1, 3, 1);
imshow(H_ideal, []);
title('Идеальный ФНЧ');

subplot(1, 3, 2);
imshow(H_butterworth, []);
title('Баттерворт (n=2)');

subplot(1, 3, 3);
imshow(H_gaussian, []);
title('Гауссовский ФНЧ');

% Применение фильтров в частотной области

% Идеальный ФНЧ
G_ideal = Fc .* H_ideal;              % фильтрация в частотной области
g_ideal = real(ifft2(ifftshift(G_ideal)));  % обратное преобразование

% Фильтр Баттерворта
G_butterworth = Fc .* H_butterworth;
g_butterworth = real(ifft2(ifftshift(G_butterworth)));

% Фильтр Гаусса
G_gaussian = Fc .* H_gaussian;
g_gaussian = real(ifft2(ifftshift(G_gaussian)));

% Отображение результатов фильтрации
figure;
subplot(2, 2, 1);
imshow(I);
title('Исходное изображение');

subplot(2, 2, 2);
imshow(g_ideal);
title('Идеальный ФНЧ (D0 = 30)');

subplot(2, 2, 3);
imshow(g_butterworth);
title('Баттерворт (D0 = 30, n = 2)');

subplot(2, 2, 4);
imshow(g_gaussian);
title('Гауссовский ФНЧ (D0 = 30)');

% Гистограммная эквализация (для идеального ФНЧ)
g_ideal_eq = histeq(g_ideal);  % эквализация гистограммы
g_butterworth_eq = histeq(g_butterworth);
g_gaussian_eq = histeq(g_gaussian);

% Отображение результатов с эквализацией
figure;
subplot(2, 2, 1);
imshow(g_ideal_eq);
title('Идеальный ФНЧ + эквализация');

subplot(2, 2, 2);
imshow(g_butterworth_eq);
title('Баттерворт + эквализация');

subplot(2, 2, 3);
imshow(g_gaussian_eq);
title('Гауссовский ФНЧ + эквализация');

figure;
subplot(2, 2, 1);
imhist(I);
title('Гистограмма оригинала');

subplot(2, 2, 2);
imhist(g_ideal_eq);
title('Гистограмма идеального ФНЧ + эквализация');

subplot(2, 2, 3);
imhist(g_butterworth_eq);
title('Гистограмма Баттерворта + эквализация');

subplot(2, 2, 4);
imhist(g_gaussian_eq);
title('Гистограмма Гаусса + эквализация');
