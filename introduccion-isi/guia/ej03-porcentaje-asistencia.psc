// Exercise 3: attendance percentage from the days of class and the days absent.
// The delivered version asked for the days present (the guide asks for the absent
// ones) and divided by zero when there were no classes.
Algoritmo PorcentajeAsistencia
	Definir diasClase, diasAusente Como Entero;
	Definir porcentaje Como Real;
	Escribir "Ingrese la cantidad de días de clase:";
	Leer diasClase;
	Escribir "Ingrese la cantidad de días ausente:";
	Leer diasAusente;
	Si diasClase <= 0 Entonces
		Escribir "La cantidad de días de clase tiene que ser mayor que cero.";
	SiNo
		Si diasAusente < 0 O diasAusente > diasClase Entonces
			Escribir "Los días ausente tienen que estar entre 0 y ", diasClase, ".";
		SiNo
			porcentaje <- (diasClase - diasAusente) * 100 / diasClase;
			Escribir "Porcentaje de asistencia: ", porcentaje, "%";
		FinSi
	FinSi
FinAlgoritmo
