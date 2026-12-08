clear;
clc;
close all;

L = 0.5;         
C = 2e-3;         
Om = 30;         
I0 = 0;          
q0 = 2e-3;        
U0 = q0 / C;    
y0 = [I0; q0; U0];     
t_span = 0:0.001:3;    
R = 0;
E0 = 0;
[t, s] = ode45(@(t, s) lc_rhs(t, s, L, C, R, E0, Om), t_span, y0);

figure('Name', 'Свободные колебания');
subplot(3, 1, 1);
plot(t, s(:, 1), 'b', 'LineWidth', 1.2);
grid on;
ylabel('I, А');
title('Свободные колебания (R = 0, E_0 = 0)');

subplot(3, 1, 2);
plot(t, s(:, 2), 'r', 'LineWidth', 1.2);
grid on;
ylabel('q, Кл');

subplot(3, 1, 3);
plot(t, s(:, 3), 'g', 'LineWidth', 1.2);
grid on;
ylabel('U, В');
xlabel('t, с');
R = 1;
E0 = 0;

[t, s] = ode45(@(t, s) lc_rhs(t, s, L, C, R, E0, Om), t_span, y0);

figure('Name', 'Затухающие колебания');
subplot(3, 1, 1);
plot(t, s(:, 1), 'b', 'LineWidth', 1.2);
grid on;
ylabel('I, А');
title('Затухающие колебания (R > 0, E_0 = 0)');

subplot(3, 1, 2);
plot(t, s(:, 2), 'r', 'LineWidth', 1.2);
grid on;
ylabel('q, Кл');

subplot(3, 1, 3);
plot(t, s(:, 3), 'g', 'LineWidth', 1.2);
grid on;
ylabel('U, В');
xlabel('t, с');
R = 1;
E0 = 5;

[t, s] = ode45(@(t, s) lc_rhs(t, s, L, C, R, E0, Om), t_span, y0);

figure('Name', 'Вынужденные колебания');
subplot(3, 1, 1);
plot(t, s(:, 1), 'b', 'LineWidth', 1.2);
grid on;
ylabel('I, А');
title('Вынужденные колебания (R > 0, E_0 > 0)');

subplot(3, 1, 2);
plot(t, s(:, 2), 'r', 'LineWidth', 1.2);
grid on;
ylabel('q, Кл');

subplot(3, 1, 3);
plot(t, s(:, 3), 'g', 'LineWidth', 1.2);
grid on;
ylabel('U, В');
xlabel('t, с');
