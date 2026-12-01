Algoritmo sin_titulo
	//Ambiente
	Definir dias_presente, dias_ausente, dias_totales Como Entero
	Definir porcentaje_asistencia Como Real
	//Algoritmo 
	Escribir "Bienvenido/a a la calculadora de asistencias en porcentajes"
	Escribir "Introduzca la cantidad de dias presente"
	Leer dias_presente
	Escribir "Ingrese el número de días totales"
	Leer dias_totales
	
	porcentaje_asistencia<- dias_presente * 100 / dias_totales
	Escribir "El porcentaje de asistencia del/la estudiante es de: ", porcentaje_asistencia "%"
FinAlgoritmo
