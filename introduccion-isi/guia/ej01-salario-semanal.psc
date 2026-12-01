// Exercise 1: weekly salary of an employee of "ALTURA SRL", paid $77 per hour.
Algoritmo SalarioSemanal
	Definir precioHora, horas, salario Como Real;
	precioHora <- 77;
	Escribir "Constructora ALTURA SRL - Salario semanal de Juan Pérez";
	Escribir "Ingrese la cantidad de horas trabajadas en la semana:";
	Leer horas;
	Si horas < 0 Entonces
		Escribir "La cantidad de horas no puede ser negativa.";
	SiNo
		salario <- horas * precioHora;
		Escribir "Salario semanal: $", salario;
	FinSi
FinAlgoritmo
