// Exercise 9: discount made on a purchase, from the full price and the amount charged.
Algoritmo DescuentoCompra
	Definir tarifa, cobrado, descuento, porcentaje Como Real;
	Escribir "Ingrese la tarifa total:";
	Leer tarifa;
	Escribir "Ingrese el monto cobrado:";
	Leer cobrado;
	Si tarifa <= 0 O cobrado < 0 O cobrado > tarifa Entonces
		Escribir "Datos incorrectos: el monto cobrado tiene que estar entre 0 y la tarifa.";
	SiNo
		descuento <- tarifa - cobrado;
		porcentaje <- descuento * 100 / tarifa;
		Escribir "Descuento: $", descuento, " (", porcentaje, "%)";
	FinSi
FinAlgoritmo
