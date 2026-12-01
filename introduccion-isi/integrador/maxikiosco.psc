// Group project (Grupo 2, scenario 2): a chain of convenience stores wants to know
// whether a $1000 bill is enough to pay for a product, and how much change to give.
// Based on the final version delivered by the group ("2. MaxiKiosco.psc"); the two
// earlier drafts said "pay with a bigger bill" when the price was exactly $1000.
// Changes: "<-" instead of "=" for the assignment, the change (vuelto) is shown, and a
// price of zero or less is rejected.
Algoritmo MaxiKiosco
	Definir billete, precio, vuelto Como Real;
	Definir producto Como Caracter;
	billete <- 1000;
	Escribir "Ingrese el nombre del producto:";
	Leer producto;
	Escribir "Ingrese el precio del producto:";
	Leer precio;
	Si precio <= 0 Entonces
		Escribir "El precio tiene que ser mayor que cero.";
	SiNo
		Si precio <= billete Entonces
			vuelto <- billete - precio;
			Escribir "Producto: ", producto, " - Precio: $", precio;
			Escribir "El dinero alcanza para el pago";
			Si vuelto > 0 Entonces
				Escribir "Vuelto a entregar: $", vuelto;
			SiNo
				Escribir "Pago justo, no hay vuelto.";
			FinSi
		SiNo
			Escribir "Pagar con un billete más grande, el precio del producto es: $", precio;
		FinSi
	FinSi
FinAlgoritmo
