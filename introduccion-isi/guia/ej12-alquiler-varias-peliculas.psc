// Exercise 12: exercise 11 reading the day and the number of movies to rent.
Algoritmo AlquilerVariasPeliculas
	Definir dia, cantidad Como Entero;
	Definir costoAlquiler, descuento, total Como Real;
	costoAlquiler <- 90;
	descuento <- 0.15;
	Escribir "Ingrese el día del alquiler (1 = lunes ... 7 = domingo):";
	Leer dia;
	Escribir "Ingrese la cantidad de películas:";
	Leer cantidad;
	Si dia < 1 O dia > 7 O cantidad < 1 Entonces
		Escribir "Datos incorrectos: el día va de 1 a 7 y la cantidad tiene que ser al menos 1.";
	SiNo
		total <- costoAlquiler * cantidad;
		Si dia <= 4 Entonces
			total <- total - total * descuento;
		FinSi
		Escribir "Costo total a abonar: $", total;
	FinSi
FinAlgoritmo
