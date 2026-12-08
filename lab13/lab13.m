clear;
clc;
close all;

A0 = 1;
nu = 2;
v = 3;
phi0 = 0;

x = linspace(-6, 6, 150);
y = linspace(-5, 5, 120);
[X, Y] = meshgrid(x, y);

R = sqrt(X.^2 + Y.^2);
t0 = 0.6;
Z0 = (A0 ./ sqrt(R.^2 + 1)) .* cos(2 * pi * nu * t0 - (2 * pi * nu / v) * R + phi0);

figure;
surf(X, Y, Z0, 'EdgeColor', 'none');
xlabel('x, м');
ylabel('y, м');
zlabel('\xi, м');
title('Сферическая волна в фиксированный момент времени');
colorbar;

t_span = linspace(0, 3, 90);

fig1 = figure;
Z1 = (A0 ./ sqrt(R.^2 + 1)) .* cos(-(2 * pi * nu / v) * R + phi0);
surf1 = surf(X, Y, Z1, 'EdgeColor', 'none');
xlabel('x, м');
ylabel('y, м');
zlabel('\xi, м');
title1 = title('Распространение сферической волны');
colorbar;
zlim([-1, 1]);
caxis([-0.6, 1]);

for t = t_span
    if ~ishandle(fig1)
        break;
    end
    Z1 = (A0 ./ sqrt(R.^2 + 1)) .* cos(2 * pi * nu * t - (2 * pi * nu / v) * R + phi0);
    set(surf1, 'ZData', Z1, 'CData', Z1);
    set(title1, 'String', ['Распространение сферической волны, t = ', num2str(t, '%.2f'), ' с']);
    drawnow;
    pause(0.03);
end

x1 = -2;
y1 = 0;
x2 = 2;
y2 = 0;

R1 = sqrt((X - x1).^2 + (Y - y1).^2);
R2 = sqrt((X - x2).^2 + (Y - y2).^2);

fig2 = figure;
Z2 = (A0 ./ sqrt(R1.^2 + 1)) .* cos(-(2 * pi * nu / v) * R1 + phi0) + ...
     (A0 ./ sqrt(R2.^2 + 1)) .* cos(-(2 * pi * nu / v) * R2 + phi0);
surf2 = surf(X, Y, Z2, 'EdgeColor', 'none');
view(2);
axis equal;
axis tight;
xlabel('x, м');
ylabel('y, м');
title2 = title('Интерференция волн от двух когерентных источников');
colorbar;
caxis([-1, 1]);

for t = t_span
    if ~ishandle(fig2)
        break;
    end
    Z2 = (A0 ./ sqrt(R1.^2 + 1)) .* cos(2 * pi * nu * t - (2 * pi * nu / v) * R1 + phi0) + ...
         (A0 ./ sqrt(R2.^2 + 1)) .* cos(2 * pi * nu * t - (2 * pi * nu / v) * R2 + phi0);
    set(surf2, 'ZData', Z2, 'CData', Z2);
    set(title2, 'String', ['Интерференция волн, t = ', num2str(t, '%.2f'), ' с']);
    drawnow;
    pause(0.03);
end
