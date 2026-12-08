clear;
clc;
close all;

A0 = 1;
z = 0.5;
lam = 633e-9;
phi0 = 0;

N = 160;
L = 8e-3;
x = linspace(-L / 2, L / 2, N);
y = x;
[X, Y] = meshgrid(x, y);

b = 2e-4;
Ls = 4e-3;
nb = 9;
nl = 60;
[sx, sy] = meshgrid(linspace(-b / 2, b / 2, nb), linspace(-Ls / 2, Ls / 2, nl));
sx = sx(:);
sy = sy(:);
dS = (b / nb) * (Ls / nl);

I_slit = field_sum(X, Y, sx, sy, dS, A0, z, lam, phi0);

figure;
subplot(1, 2, 1);
imagesc(x * 1e3, y * 1e3, I_slit);
axis xy;
axis image;
colorbar;
xlabel('x, мм');
ylabel('y, мм');
title('Дифракция на щели');

subplot(1, 2, 2);
plot(x * 1e3, I_slit(round(N / 2), :), 'b', 'LineWidth', 1.4);
grid on;
xlabel('x, мм');
ylabel('I, отн. ед.');
title('Профиль интенсивности');

fig1 = figure;
him1 = imagesc(x * 1e3, y * 1e3, zeros(N));
ax1 = gca;
axis xy;
axis image;
colorbar;
xlabel('x, мм');
ylabel('y, мм');
ht1 = title('Дифракция на квадратном отверстии');

a_span = 1e-4 : 0.25e-4 : 3.5e-4;

for a = a_span
    if ~ishandle(fig1)
        break;
    end
    na = max(6, round(30 * a / 5e-4));
    [sx, sy] = meshgrid(linspace(-a / 2, a / 2, na), linspace(-a / 2, a / 2, na));
    sx = sx(:);
    sy = sy(:);
    dS = (a / na)^2;

    I_sq = field_sum(X, Y, sx, sy, dS, A0, z, lam, phi0);

    set(him1, 'CData', I_sq);
    set(ax1, 'CLim', [0, max(I_sq(:))]);
    set(ht1, 'String', ['Квадратное отверстие, сторона a = ', num2str(a * 1e3, '%.2f'), ' мм']);
    drawnow;
    pause(0.25);
end

fig2 = figure;
him2 = imagesc(x * 1e3, y * 1e3, zeros(N));
ax2 = gca;
axis xy;
axis image;
colorbar;
xlabel('x, мм');
ylabel('y, мм');
ht2 = title('Дифракция на круглом отверстии');

r_span = 0.5e-4 : 0.2e-4 : 2.2e-4;

for rr = r_span
    if ~ishandle(fig2)
        break;
    end
    na = 25;
    [gx, gy] = meshgrid(linspace(-rr, rr, na), linspace(-rr, rr, na));
    mask = (gx.^2 + gy.^2) <= rr^2;
    sx = gx(mask);
    sy = gy(mask);
    dS = (2 * rr / na)^2;

    I_cr = field_sum(X, Y, sx, sy, dS, A0, z, lam, phi0);

    set(him2, 'CData', I_cr);
    set(ax2, 'CLim', [0, max(I_cr(:))]);
    set(ht2, 'String', ['Круглое отверстие, радиус R = ', num2str(rr * 1e3, '%.2f'), ' мм']);
    drawnow;
    pause(0.25);
end
