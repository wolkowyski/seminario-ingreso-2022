// The four basic operations between two numbers.
// Delivered as "Test_2.psc": dividing by zero stopped the program with an error,
// so the division is only done when the second value is not zero.
Algoritmo OperacionesBasicas
	Definir valor1, valor2 Como Real;
	Escribir "Ingrese un valor:";
	Leer valor1;
	Escribir "Ingrese un segundo valor:";
	Leer valor2;
	Escribir "La suma es: ", valor1 + valor2;
	Escribir "La resta es: ", valor1 - valor2;
	Escribir "La multiplicación es: ", valor1 * valor2;
	Si valor2 <> 0 Entonces
		Escribir "La división es: ", valor1 / valor2;
	SiNo
		Escribir "La división no se puede calcular: el divisor es cero.";
	FinSi
FinAlgoritmo
