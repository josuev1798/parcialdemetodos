% Datos del ensayo
f = [10.0:2.5:107.5]; 
V = [0.842, 0.911, 0.986, 1.062, 1.143, 1.227, 1.314, 1.401, 1.482, 1.551, ...
    1.216, 1.048, 0.866, 0.689, 0.521, 0.364, 0.223, 0.103, 0.012, -0.041, ...
    -0.057, -0.034, 0.018, 0.096, 0.197, 0.318, 0.452, 0.579, 0.700, 0.809, ...
    0.611, 0.688, 0.756, 0.811, 0.856, 0.894, 0.926, 0.954, 0.980, 1.004];

% --- Interpolación Spline para graficación ---
f_fine = linspace(min(f), max(f), 500); % Frecuencia densa para curva suave
V_spline_curve = interp1(f, V, f_fine, 'spline');

% --- Graficación ---
figure('Color', 'w');
plot(f, V, 'ro', 'MarkerSize', 6, 'LineWidth', 1.5); hold on;
plot(f_fine, V_spline_curve, 'b-', 'LineWidth', 1.5);
grid on;
xlabel('Frecuencia (kHz)');
ylabel('Voltaje V(V)');
title('Comportamiento de V(f) - Ajuste por Spline Cúbico');
legend('Datos experimentales', 'Interpolación Spline');

% Marcar cruces por cero encontrados en la Parte 3
% (Ejemplo: aprox 55.7 y 64.1)
yline(0, 'k--', 'Nivel 0');