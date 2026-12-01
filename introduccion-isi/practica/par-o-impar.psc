// Says whether an integer is even or odd.
// Delivered as two almost identical files ("par o impar.psc" and "par si o no.psc"),
// joined here. MOD of a negative number gives a negative remainder in PSeInt
// (-3 MOD 2 = -1), so the test is "remainder = 0" and not "remainder = 1".
Algoritmo ParOImpar
	Definir numero Como Entero;
	Escribir "Ingrese un número entero:";
	Leer numero;
	Si numero MOD 2 = 0 Entonces
		Escribir "El número ", numero, " es par.";
	SiNo
		Escribir "El número ", numero, " es impar.";
	FinSi
FinAlgoritmo
