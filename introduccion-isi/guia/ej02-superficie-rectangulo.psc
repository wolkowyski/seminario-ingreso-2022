// Exercise 2: area of a rectangle, b * h.
// The delivered "Superficie_Triángulo.psc" computed exactly this, under a triangle's name.
Algoritmo SuperficieRectangulo
	Definir base, altura, superficie Como Real;
	Escribir "Ingrese la base del rectángulo:";
	Leer base;
	Escribir "Ingrese la altura del rectángulo:";
	Leer altura;
	Si base <= 0 O altura <= 0 Entonces
		Escribir "La base y la altura tienen que ser mayores que cero.";
	SiNo
		superficie <- base * altura;
		Escribir "La superficie del rectángulo es: ", superficie;
	FinSi
FinAlgoritmo
