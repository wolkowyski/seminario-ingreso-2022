// Exercise 6: check that a date (day, month, year) is correct.
// Follows the rules of the guide: day up to 31, month up to 12, year up to 2022 (the
// year of the course), plus the lower bounds the guide leaves implicit (no day,
// month or year below 1). It does not check the days of each month (31/04 passes).
Algoritmo FechaCorrecta
	Definir dia, mes, anio Como Entero;
	Escribir "Ingrese el día:";
	Leer dia;
	Escribir "Ingrese el mes:";
	Leer mes;
	Escribir "Ingrese el año:";
	Leer anio;
	Si dia >= 1 Y dia <= 31 Y mes >= 1 Y mes <= 12 Y anio >= 1 Y anio <= 2022 Entonces
		Escribir "La fecha es correcta";
	SiNo
		Escribir "La fecha es incorrecta";
	FinSi
FinAlgoritmo
