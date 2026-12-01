// Compares two numbers and says which one is greater.
// Delivered as "Mayor_o_menor_que.psc": the "equal" message talked about absolute
// value, which does not apply (-3 and 3 are different), and it accepted only integers.
Algoritmo MayorOMenor
	Definir valor1, valor2 Como Real;
	Escribir "Ingrese un valor:";
	Leer valor1;
	Escribir "Ingrese otro valor:";
	Leer valor2;
	Si valor1 > valor2 Entonces
		Escribir "El primer valor es el mayor.";
	SiNo
		Si valor1 < valor2 Entonces
			Escribir "El segundo valor es el mayor.";
		SiNo
			Escribir "Los dos valores son iguales.";
		FinSi
	FinSi
FinAlgoritmo
