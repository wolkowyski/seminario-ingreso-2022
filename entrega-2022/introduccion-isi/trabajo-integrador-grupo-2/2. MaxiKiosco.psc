Algoritmo MaxiKiosco
	Definir pago, precio Como Real;
	Definir x como caracter;
	pago= 1000;
	
	Escribir ("Ingresar el nombre del producto");
	Leer x;
	Escribir ("Ingrese el valor del producto");
	Leer precio;
	Si precio <= pago entonces
		Escribir "El dinero alcanza para el pago: ", x, ". ", " Su precio es: $", precio;
		SiNO
			Escribir "Pagar con un billete más grande, el precio del producto es: $", precio;
		FinSi
FinAlgoritmo