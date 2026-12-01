# Programas de práctica

Los primeros programas en PSeInt del seminario, hechos durante los talleres. Los originales están sin cambios en [`entrega-2022/introduccion-isi/practica`](../../entrega-2022/introduccion-isi/practica).

| Original | Versión mantenida | Qué se corrigió |
|---|---|---|
| `Días de la semana.psc` | [`dias-de-la-semana.psc`](dias-de-la-semana.psc) | decía "Vienres"; el algoritmo se llamaba `Francia_segundo` |
| `Mayor_o_menor_que.psc` | [`mayor-o-menor.psc`](mayor-o-menor.psc) | el mensaje de "iguales" hablaba de valor absoluto (−3 y 3 no son iguales); solo aceptaba enteros |
| `par o impar.psc` y `par si o no.psc` | [`par-o-impar.psc`](par-o-impar.psc) | eran casi idénticos; quedó uno, que muestra el número |
| `Test_1.psc` | [`leer-y-mostrar.psc`](leer-y-mostrar.psc) | la variable se usaba sin definirla |
| `Test_2.psc` | [`operaciones-basicas.psc`](operaciones-basicas.psc) | dividir por cero cortaba el programa con un error |
| `Superficie_Triángulo.psc` | [`../guia/ej02-superficie-rectangulo.psc`](../guia/ej02-superficie-rectangulo.psc) | calculaba b × h (rectángulo) con nombre de triángulo; `SUP` no estaba definida |
| `porcentaje asistencia.psc` | [`../guia/ej03-porcentaje-asistencia.psc`](../guia/ej03-porcentaje-asistencia.psc) | pedía días presentes (la guía pide ausentes); dividía por cero sin días de clase |
| `dólares a pesos.psc` | [`../guia/ej10-dolares-a-pesos.psc`](../guia/ej10-dolares-a-pesos.psc) | definía `pesos_argentinos` y usaba `pesos_argentino`; cotización fija en 367; faltaban comas en la salida |
| `proyecto integrador (pseint).psc` y `… pt2.psc` | [`../integrador/maxikiosco.psc`](../integrador/maxikiosco.psc) | borradores del integrador: con un precio de $1000 justos pedían un billete más grande |

Los tres de la mitad de la tabla son ejercicios de la guía, así que la versión mantenida está con los demás ejercicios en [`../guia`](../guia).
