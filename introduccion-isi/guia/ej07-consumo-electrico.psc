// Exercise 7: amount to pay for the kilowatts consumed in a month.
//   up to 200 kW               -> $0.05 per kW
//   more than 200, under 1000  -> $0.10 per kW
//   1000 kW or more            -> $0.15 per kW
Algoritmo ConsumoElectrico
	Definir kilowatts, precio, importe Como Real;
	Escribir "Ingrese los kilowatts consumidos en el mes:";
	Leer kilowatts;
	Si kilowatts < 0 Entonces
		Escribir "El consumo no puede ser negativo.";
	SiNo
		Si kilowatts <= 200 Entonces
			precio <- 0.05;
		SiNo
			Si kilowatts < 1000 Entonces
				precio <- 0.1;
			SiNo
				precio <- 0.15;
			FinSi
		FinSi
		importe <- kilowatts * precio;
		Escribir "Precio del kilowatt: $", precio;
		Escribir "Importe a pagar: $", importe;
	FinSi
FinAlgoritmo
