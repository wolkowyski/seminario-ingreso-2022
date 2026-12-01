// Exercise 10: an amount in dollars converted to pesos.
// The delivered "dólares a pesos.psc" had the exchange rate fixed at 367; here it is
// read, because it changes every day.
Algoritmo DolaresAPesos
	Definir dolares, cotizacion, pesos Como Real;
	Escribir "Ingrese la cantidad de dólares:";
	Leer dolares;
	Escribir "Ingrese la cotización del dólar en pesos:";
	Leer cotizacion;
	Si dolares < 0 O cotizacion <= 0 Entonces
		Escribir "La cantidad no puede ser negativa y la cotización tiene que ser mayor que cero.";
	SiNo
		pesos <- dolares * cotizacion;
		Escribir "US$", dolares, " equivalen a $", pesos;
	FinSi
FinAlgoritmo
