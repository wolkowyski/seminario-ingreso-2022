Algoritmo Calculadora_Maxikiosco
	//Ambiente
	
	//Variables
	Definir valor1, valor2 Como Entero

	//Algoritmo 
	Escribir ("Bienvenido/a a la cadena de Maxikioscos")
	Escribir ("El programa verifica si debe dar vuelto al cliente")
	Escribir ("Ingrese el valor del producto a comprar")
	Leer valor1
	Escribir ("Ingrese la denominación del billete con el cual realizará el pago")
	Leer valor2
	vuelto<- valor2 - valor1
	faltante<- valor1 - valor2
	Si valor1 < valor2 Entonces
		Escribir ("El vuelto de su compra es: "), vuelto
	Sino Escribir ("Pagar con un billete más grande, el precio del producto es: $"), valor1 
		Escribir ("Se necesitan: $"), faltante (" para completar la compra")
	FinSi
FinAlgoritmo

