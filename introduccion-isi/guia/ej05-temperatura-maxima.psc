// Exercise 5: update the maximum temperature of the month if the one measured today is higher.
Algoritmo TemperaturaMaxima
	Definir maxima, hoy Como Real;
	Escribir "Ingrese la temperatura máxima del mes:";
	Leer maxima;
	Escribir "Ingrese la temperatura medida hoy:";
	Leer hoy;
	Si hoy > maxima Entonces
		maxima <- hoy;
		Escribir "Nueva temperatura máxima del mes: ", maxima;
	SiNo
		Escribir "La temperatura máxima del mes sigue siendo: ", maxima;
	FinSi
FinAlgoritmo
