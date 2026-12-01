// Exercise 13: exercise 12 plus a promotion: renting 3 or more movies from Monday to
// Thursday takes another $75 off the total. The 15% is applied first and the $75
// after, in the order the guide states them.
Algoritmo AlquilerConPromocion
	Definir dia, cantidad Como Entero;
	Definir costoAlquiler, descuento, promocion, total Como Real;
	costoAlquiler <- 90;
	descuento <- 0.15;
	promocion <- 75;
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
			Si cantidad >= 3 Entonces
				total <- total - promocion;
			FinSi
		FinSi
		Escribir "Costo total a abonar: $", total;
	FinSi
FinAlgoritmo
