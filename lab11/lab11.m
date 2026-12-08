clear;
clc;
close all;

E = 5e4;
B = 0.5;

x0 = 0;
y0 = 0;
v0 = 2e5;
alpha = 20 * pi / 180;

vx0 = v0 * cos(alpha);
vy0 = v0 * sin(alpha);
s0 = [x0; y0; vx0; vy0];

m = 1.67e-27;
q = 1.6e-19;

Tc = 2 * pi * m / (abs(q) * B);
t_span = linspace(0, 4 * Tc, 600);

[t, s] = ode45(@(t, s) lorentz_rhs(t, s, m, q, E, B), t_span, s0);

x = s(:, 1);
y = s(:, 2);
vx = s(:, 3);
vy = s(:, 4);
v = sqrt(vx.^2 + vy.^2);

figure('Name', 'Протон');

subplot(1, 2, 2);
plot(t, v, 'b', 'LineWidth', 1.4);
grid on;
xlabel('t, с');
ylabel('v, м/с');
title('Скорость протона v(t)');

subplot(1, 2, 1);
hold on;
grid on;
axis equal;
xlabel('x, м');
ylabel('y, м');
title('Траектория протона');

pad = 0.08 * max(max(x) - min(x), max(y) - min(y));
axis([min(x) - pad, max(x) + pad, min(y) - pad, max(y) + pad]);

track = plot(x(1), y(1), 'b-', 'LineWidth', 1.2);
point = plot(x(1), y(1), 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');

for k = 1:3:length(t)
    if ~ishandle(point)
        break;
    end
    set(track, 'XData', x(1:k), 'YData', y(1:k));
    set(point, 'XData', x(k), 'YData', y(k));
    drawnow;
    pause(0.02);
end

m = 9.11e-31;
q = -1.6e-19;

Tc = 2 * pi * m / (abs(q) * B);
t_span = linspace(0, 4 * Tc, 600);

[t, s] = ode45(@(t, s) lorentz_rhs(t, s, m, q, E, B), t_span, s0);

x = s(:, 1);
y = s(:, 2);
vx = s(:, 3);
vy = s(:, 4);
v = sqrt(vx.^2 + vy.^2);

figure('Name', 'Электрон');

subplot(1, 2, 2);
plot(t, v, 'r', 'LineWidth', 1.4);
grid on;
xlabel('t, с');
ylabel('v, м/с');
title('Скорость электрона v(t)');

subplot(1, 2, 1);
hold on;
grid on;
axis equal;
xlabel('x, м');
ylabel('y, м');
title('Траектория электрона');

pad = 0.08 * max(max(x) - min(x), max(y) - min(y));
axis([min(x) - pad, max(x) + pad, min(y) - pad, max(y) + pad]);

track = plot(x(1), y(1), 'r-', 'LineWidth', 1.2);
point = plot(x(1), y(1), 'bo', 'MarkerSize', 8, 'MarkerFaceColor', 'b');

for k = 1:3:length(t)
    if ~ishandle(point)
        break;
    end
    set(track, 'XData', x(1:k), 'YData', y(1:k));
    set(point, 'XData', x(k), 'YData', y(k));
    drawnow;
    pause(0.02);
end
