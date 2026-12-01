// Exercise 8: leap year. Multiples of 4 are leap years, except those ending in 00,
// which are leap years only when they are also multiples of 400 (2000 yes, 1900 no).
Algoritmo AnioBisiesto
	Definir anio Como Entero;
	Escribir "Ingrese un año:";
	Leer anio;
	Si (anio MOD 4 = 0 Y anio MOD 100 <> 0) O anio MOD 400 = 0 Entonces
		Escribir "El año ", anio, " es bisiesto.";
	SiNo
		Escribir "El año ", anio, " no es bisiesto.";
	FinSi
FinAlgoritmo
