// Exercise 11: cost of renting a movie ($90), 15% off from Monday to Thursday.
// The day is read as a number (1 = Monday ... 7 = Sunday) so that a typo or a
// missing accent ("Miercoles") cannot change the price.
Algoritmo AlquilerPelicula
	Definir dia Como Entero;
	Definir costoAlquiler, descuento, total Como Real;
	costoAlquiler <- 90;
	descuento <- 0.15;
	Escribir "Ingrese el día del alquiler (1 = lunes ... 7 = domingo):";
	Leer dia;
	Si dia < 1 O dia > 7 Entonces
		Escribir "El día tiene que estar entre 1 y 7.";
	SiNo
		Si dia <= 4 Entonces
			total <- costoAlquiler - costoAlquiler * descuento;
		SiNo
			total <- costoAlquiler;
		FinSi
		Escribir "Costo total a abonar: $", total;
	FinSi
FinAlgoritmo
