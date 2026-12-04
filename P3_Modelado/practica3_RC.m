%% Declarar PATH con funciones de Simulink
addpath('C:\Users\Dell\OneDrive\Documentos\MATLAB\ArduinoIO_2020\simulink')
%% Declarar Arduino
delete(instrfind({'Port'},{'COM6'}))
a = myarduino('COM6');

%% Configuracion de puerto
pinMode(a,13,'output');     % Led fisico Arduino
pinMode(a,10,'output');     % Salida a Capacitor

% Extraer vector de tiempo y señales desde out.data
t = out.data.Time;
signals = out.data.Data;
r = out.data.Data(:,1);
y = out.data.Data(:,2);
Ts = t(2) - t(1);

% Crear figura limpia con fondo blanco para reporte
figure('Color', 'w', 'Name', 'Respuesta Control Proporcional');
plot(t, signals(:,1), '--r', 'LineWidth', 1.8); hold on;
plot(t, signals(:,2), '-b',  'LineWidth', 1.8);
grid on;

% Etiquetas, título y leyenda
title('Respuesta en Lazo Cerrado del Circuito RC (Control P)', 'FontSize', 12);
xlabel('Tiempo (s)', 'FontSize', 11);
ylabel('Voltaje (V)', 'FontSize', 11);
legend('Referencia r(t) = 3 V', 'Voltaje del Capacitor y(t)', 'Location', 'best');
ylim([0 3.5]);