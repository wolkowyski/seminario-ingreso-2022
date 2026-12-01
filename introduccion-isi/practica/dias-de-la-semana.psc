// Shows the name of the day for a number from 1 (Monday) to 7 (Sunday).
// Delivered as "Días de la semana.psc": fixed the "Vienres" typo and the algorithm name.
Algoritmo DiaDeLaSemana
	Definir numero Como Entero;
	Escribir "Ingrese un número del 1 al 7:";
	Leer numero;
	Segun numero Hacer
		1:
			Escribir "Lunes";
		2:
			Escribir "Martes";
		3:
			Escribir "Miércoles";
		4:
			Escribir "Jueves";
		5:
			Escribir "Viernes";
		6:
			Escribir "Sábado";
		7:
			Escribir "Domingo";
		De Otro Modo:
			Escribir "El número ingresado debe estar entre 1 y 7.";
	FinSegun
FinAlgoritmo
