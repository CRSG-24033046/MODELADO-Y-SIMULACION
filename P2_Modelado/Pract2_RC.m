%% Declarar PATH con funciones de Simulink
addpath('C:\Users\Dell\OneDrive\Documentos\MATLAB\ArduinoIO_2020\simulink')
%% Declarar Arduino
delete(instrfind({'Port'},{'COM12'}))
a = myarduino('COM12');

%% Configuracion de puerto
pinMode(a,13,'output');     % Led fisico Arduino
pinMode(a,10,'output');     % Salida a Capacitor

%% Datos adquiridos de la entrada y salida del proceso
if isstruct(out.data)
    campos = fieldnames(out.data);
    t = out.data.(campos{1}).Time;
    entrada = out.data.(campos{1}).Data;
    salida = out.data.(campos{2}).Data;
elseif iscell(out.data)
    t = out.data{1}.Time;
    entrada = out.data{1}.Data;
    salida = out.data{2}.Data;
else
    t = out.data.Time;
    entrada = out.data.Data(:,1);
    salida = out.data.Data(:,2);
end

%% Graficación del proceso
figure;
plot(t, entrada, 'r', 'LineWidth', 1.5);
hold on;
plot(t, salida, 'b', 'LineWidth', 1.5);
grid on;
title(["Respuesta al escalón de un sistema RC", "con \tau = 1.0340 s"]);
legend("Entrada (Pin 10)", "Salida Capacitor (Pin A0)", "Location", "southeast");
xlabel("Tiempo (s)");
ylabel("Voltaje (v)");
legend("Entrada (Pin 10)", "Salida Capacitor (Pin A0)");
ylim([-0.5 5.5]);