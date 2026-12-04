%% Declarar PATH con funciones de Simulink
addpath('C:\Users\Dell\OneDrive\Documentos\MATLAB\ArduinoIO_2020\simulink')
%% Declarar Arduino
delete(instrfind({'Port'},{'COM12'}))
a = myarduino('COM12');

%% Configuracion de puerto
pinMode(a,13,'output');     % Led fisico Arduino
pinMode(a,10,'output');     % Salida a Capacitor

%% Datos adquiridos de la entrada del proceso
t = out.data.Time;
entrada = out.data.Data(:,1);

%% Datos adquiridos de la salida del proceso
t = out.data.Time;
salida = out.data.Data(:,2);

%% Graficación del proceso
plot(t,entrada,'r',t,salida,'b')
grid("on")
title("Respuesta al escalon de un sistema RC con T = 1.0340")
xlabel("Tiempo (s)")
ylabel("Voltaje (v)")