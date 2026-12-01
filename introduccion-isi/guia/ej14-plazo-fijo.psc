// Exercise 14: interest of a fixed-term deposit (plazo fijo) in pesos.
//   - term: from 30 days (1 month) to 12 months;
//   - minimum amount: $1000;
//   - 3% per month under 4 months, 5% per month from 4 months on (the guide says
//     "more than 4"; the class example uses 4 or more, and so does this).
// Example of the guide: $5000 for 6 months -> 5000 * 0.05 * 6 = $1500.
Algoritmo PlazoFijo
	Definir dinero, tasa, interes Como Real;
	Definir meses Como Entero;
	Escribir "Ingrese el dinero a invertir:";
	Leer dinero;
	Si dinero < 1000 Entonces
		Escribir "El monto mínimo para un plazo fijo es de $1000. Operación cancelada.";
	SiNo
		Escribir "Ingrese la cantidad de meses del plazo fijo:";
		Leer meses;
		Si meses < 1 O meses > 12 Entonces
			Escribir "El plazo tiene que estar entre 1 y 12 meses. Operación cancelada.";
		SiNo
			Si meses < 4 Entonces
				tasa <- 0.03;
			SiNo
				tasa <- 0.05;
			FinSi
			interes <- dinero * tasa * meses;
			Escribir "Tasa mensual: ", tasa * 100, "%";
			Escribir "Intereses generados: $", interes;
			Escribir "Total al finalizar el plazo: $", dinero + interes;
		FinSi
	FinSi
FinAlgoritmo
