% (Incluye aquí el código de cálculo previo del archivo spline_natural.m)

% Para graficar, creamos un vector de frecuencia más denso
f_fine = linspace(min(f), max(f), 500);
V_spline_fine = spline(f, [0, V, 0], f_fine);
Z_spline_fine = spline(f, [0, Z, 0], f_fine);

% Crear figuras
figure;

% Gráfico para V
subplot(2,1,1);
plot(f, V, 'ro', 'DisplayName', 'Datos Originales'); hold on;
plot(f_fine, V_spline_fine, 'b-', 'DisplayName', 'Spline Cúbico Natural');
title('Ajuste de Spline Cúbico Natural para V');
xlabel('f (kHz)'); ylabel('V (V)');
legend; grid on;

% Gráfico para |Z|
subplot(2,1,2);
plot(f, Z, 'go', 'DisplayName', 'Datos Originales'); hold on;
plot(f_fine, Z_spline_fine, 'm-', 'DisplayName', 'Spline Cúbico Natural');
title('Ajuste de Spline Cúbico Natural para |Z|');
xlabel('f (kHz)'); ylabel('|Z| (\Omega)');
legend; grid on;