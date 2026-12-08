clear;
clc;
close all;

k = 9e9;

Q1 = 2e-6;
X1 = -0.6;
Y1 = 0;

Q2 = 2e-6;
X2 = 0.6;
Y2 = 0;

q3 = -3e-8;
m3 = 1e-4;
x03 = 0;
y03 = 1.2;
v03 = 3;
al3 = 180 * pi / 180;
vx03 = v03 * cos(al3);
vy03 = v03 * sin(al3);

q4 = -3e-8;
m4 = 1e-4;
x04 = 0;
y04 = -0.9;
v04 = 2.5;
al4 = 0;
vx04 = v04 * cos(al4);
vy04 = v04 * sin(al4);

s0 = [x03; y03; vx03; vy03; x04; y04; vx04; vy04];
t_span = 0:0.01:6;

[t, s] = ode45(@(t, s) charges_rhs(t, s, k, Q1, Q2, X1, Y1, X2, Y2, q3, q4, m3, m4), t_span, s0);

x3 = s(:, 1);
y3 = s(:, 2);
vx3 = s(:, 3);
vy3 = s(:, 4);

x4 = s(:, 5);
y4 = s(:, 6);
vx4 = s(:, 7);
vy4 = s(:, 8);

v3 = sqrt(vx3.^2 + vy3.^2);
v4 = sqrt(vx4.^2 + vy4.^2);

figure('Name', 'Скорости частиц');
plot(t, v3, 'b', 'LineWidth', 1.4);
hold on;
plot(t, v4, 'g', 'LineWidth', 1.4);
grid on;
xlabel('t, с');
ylabel('v, м/с');
title('Скорости движущихся частиц');
legend('Частица 3', 'Частица 4', 'Location', 'best');

fig = figure('Name', 'Анимация движения');
hold on;
grid on;
axis equal;

plot(X1, Y1, 'ro', 'MarkerSize', 12, 'MarkerFaceColor', 'r');
plot(X2, Y2, 'ro', 'MarkerSize', 12, 'MarkerFaceColor', 'r');

track3 = plot(x3(1), y3(1), 'b-', 'LineWidth', 1.2);
track4 = plot(x4(1), y4(1), 'g-', 'LineWidth', 1.2);

point3 = plot(x3(1), y3(1), 'bo', 'MarkerSize', 8, 'MarkerFaceColor', 'b');
point4 = plot(x4(1), y4(1), 'go', 'MarkerSize', 8, 'MarkerFaceColor', 'm');

xlabel('x, м');
ylabel('y, м');
title('Движение заряженных частиц в поле двух зарядов');

lim = 1.15 * max(abs([x3; y3; x4; y4; X1; X2]));
axis([-lim, lim, -lim, lim]);

for n = 1:2:length(t)
    if ~ishandle(fig)
        break;
    end
    set(point3, 'XData', x3(n), 'YData', y3(n));
    set(point4, 'XData', x4(n), 'YData', y4(n));
    set(track3, 'XData', x3(1:n), 'YData', y3(1:n));
    set(track4, 'XData', x4(1:n), 'YData', y4(1:n));
    drawnow;
    pause(0.02);
end
