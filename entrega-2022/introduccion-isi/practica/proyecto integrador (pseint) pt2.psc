Algoritmo Calculadora_Maxikiosco
	//Ambiente
	
	//Variables
	Definir dinero, producto Como entero
	//Constantes

	//Algoritmo 
	Escribir ("Bienvenido/a a la cadena de Maxikioscos")
	Escribir ("El programa verifica si debe dar vuelto al cliente en función al producto que se vende")
	Escribir ("Ingrese el valor del producto a comprar (Fernet 750ml)")
	Leer producto
	Escribir ("Ingrese la cantidad de dinero con la que va a comprar")
	Leer dinero
	Si dinero > producto Entonces
		Escribir ("Fernet 750ml")
		Escribir ("$"), producto
		Escribir ("¡El dinero alcanza para el pago!")
	Sino Escribir ("Pagar con un billete más grande, el precio del producto es: $"), producto 
	FinSi
FinAlgoritmo