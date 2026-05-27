% Datos proporcionados
f_data = [57.5, 60.0, 62.5, 65.0, 67.5, 70.0];
v_data = [-0.041, -0.057, -0.034, 0.018, 0.096, 0.197];

% 1. Método de Bisección (Interpolación lineal)
% Definimos una función anónima para buscar la raíz del cruce lineal
f_interp = @(x) interp1(f_data, v_data, x, 'linear');
raiz_biseccion = fzero(f_interp, [62.5, 65.0]);

% 2. Método de Spline Cúbico
% Creamos el spline
cs = spline(f_data, v_data);

% Para encontrar la raíz del spline en MATLAB, una forma eficiente
% es buscar el cero del polinomio cúbico en el intervalo
% Extraemos los coeficientes del spline en el intervalo [62.5, 65.0]
% En este caso es el segmento 3 (entre 62.5 y 65.0)
pp = spline(f_data, v_data);
coefs_segmento = pp.coefs(3, :); % Coeficientes del polinomio a*x^3 + b*x^2 + c*x + d

% Resolvemos las raíces del polinomio
raices_polinomio = roots(coefs_segmento);

% Ajustamos las raíces al desplazamiento del intervalo
% La función roots asume que el intervalo empieza en 0. 
% Debemos sumar el punto inicial del segmento (62.5)
raiz_spline = raices_polinomio(end) + 62.5; 

fprintf('Raíz encontrada por Bisección (lineal): %.4f kHz\n', raiz_biseccion);
fprintf('Raíz encontrada por Spline Cúbico: %.4f kHz\n', raiz_spline);
fprintf('Diferencia: %.6f kHz\n', abs(raiz_spline - raiz_biseccion));
