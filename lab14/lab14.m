clear;
clc;
close all;

A = 1;
nu = 2;
v = 3;
om = 2 * pi * nu;
kk = om / v;
lam = v / nu;

x1 = 6;
x = linspace(0, x1, 1000);
xn = x1 - (0:floor(x1 / (lam / 2))) * (lam / 2);

t0 = 0.5;
xi1 = A * cos(om * t0 - kk * (x - x1));
xi2 = A * cos(om * t0 + kk * (x - x1) + pi);
xi = xi1 + xi2;

figure;
hold on;
grid on;
plot(x, xi1, 'b--', 'LineWidth', 1.1);
plot(x, xi2, 'g--', 'LineWidth', 1.1);
plot(x, xi, 'r-', 'LineWidth', 1.8);
plot(xn, zeros(size(xn)), 'ko', 'MarkerSize', 7, 'MarkerFaceColor', 'k');
plot([x1, x1], [-2.2, 2.2], 'k-', 'LineWidth', 3);
xlabel('x, м');
ylabel('\xi, м');
ylim([-2.2, 2.2]);
xlim([0, x1 + 0.2]);
title('Образование стоячей волны в фиксированный момент времени');
legend('Набегающая волна', 'Отраженная волна', 'Стоячая волна', 'Узлы', 'Препятствие', 'Location', 'SouthWest');

fig = figure;
hold on;
grid on;
h1 = plot(x, xi1, 'b--', 'LineWidth', 1.1);
h2 = plot(x, xi2, 'g--', 'LineWidth', 1.1);
h3 = plot(x, xi, 'r-', 'LineWidth', 1.8);
plot(xn, zeros(size(xn)), 'ko', 'MarkerSize', 7, 'MarkerFaceColor', 'k');
plot([x1, x1], [-2.2, 2.2], 'k-', 'LineWidth', 3);
xlabel('x, м');
ylabel('\xi, м');
ylim([-2.2, 2.2]);
xlim([0, x1 + 0.2]);
hti = title('Динамика стоячей волны, t = 0.00 с');
legend('Набегающая волна', 'Отраженная волна', 'Стоячая волна', 'Узлы', 'Препятствие', 'Location', 'SouthWest');

t_span = linspace(0, 3, 150);

for t = t_span
    if ~ishandle(fig)
        break;
    end
    xi1 = A * cos(om * t - kk * (x - x1));
    xi2 = A * cos(om * t + kk * (x - x1) + pi);
    xi = xi1 + xi2;
    set(h1, 'YData', xi1);
    set(h2, 'YData', xi2);
    set(h3, 'YData', xi);
    set(hti, 'String', ['Динамика стоячей волны, t = ', num2str(t, '%.2f'), ' с']);
    drawnow;
    pause(0.03);
end
