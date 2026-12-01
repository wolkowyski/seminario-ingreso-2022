// Exercise 4: total of a purchase of 3 items plus 21% VAT (IVA).
// Only sequential structures: the seminar did not cover loops.
Algoritmo TotalCompra
	Definir precio1, precio2, precio3, subtotal, iva, total Como Real;
	Escribir "Ingrese el precio del primer artículo:";
	Leer precio1;
	Escribir "Ingrese el precio del segundo artículo:";
	Leer precio2;
	Escribir "Ingrese el precio del tercer artículo:";
	Leer precio3;
	subtotal <- precio1 + precio2 + precio3;
	iva <- subtotal * 0.21;
	total <- subtotal + iva;
	Escribir "Subtotal: $", subtotal;
	Escribir "IVA (21%): $", iva;
	Escribir "Total de la compra: $", total;
FinAlgoritmo
