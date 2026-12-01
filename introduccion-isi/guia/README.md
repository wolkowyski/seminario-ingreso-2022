# Guía de ejercicios: Introducción a ISI

Resolución de la [guía de ejercicios](../../docs/catedra/introduccion-isi/Guía%20de%20ejercicios.pdf) del módulo. La consigna pide, para cada problema, **pseudocódigo, diagrama de flujo y prueba de escritorio**, usando las estructuras vistas en el seminario: secuencial y condicional (no se vieron estructuras repetitivas).

Cada ejercicio tiene:

- el programa en PSeInt (`ejNN-*.psc`), que se puede abrir y ejecutar en PSeInt;
- la **acción** en el pseudocódigo de la cátedra (Ambiente, Constantes, Variables, Algoritmo);
- el **diagrama de flujo** en Mermaid (GitHub lo dibuja);
- la **prueba de escritorio**, con los mismos valores que usan las [pruebas automáticas](../tests/casos).

En los diagramas, los óvalos son inicio y fin, los paralelogramos son entrada y salida, los rectángulos son asignaciones y los rombos son decisiones.

| # | Problema | Estructuras |
|---|---|---|
| [1](#1-salario-semanal) | Salario semanal a $77 la hora | secuencial + validación |
| [2](#2-superficie-de-un-rectángulo) | Superficie de un rectángulo | secuencial + validación |
| [3](#3-porcentaje-de-asistencia) | Porcentaje de asistencia | condicionales anidados |
| [4](#4-total-de-una-compra-con-iva) | Total de una compra con IVA | secuencial |
| [5](#5-temperatura-máxima-del-mes) | Actualizar la temperatura máxima | condicional doble |
| [6](#6-fecha-correcta) | Validar una fecha | condición compuesta |
| [7](#7-consumo-eléctrico) | Importe según el consumo eléctrico | condicionales anidados |
| [8](#8-año-bisiesto) | Año bisiesto | condición compuesta con MOD |
| [9](#9-descuento-de-una-compra) | Descuento de una compra | condicional doble |
| [10](#10-dólares-a-pesos) | Dólares a pesos | secuencial + validación |
| [11](#11-alquiler-de-una-película) | Alquiler de una película | condicionales anidados |
| [12](#12-alquiler-de-varias-películas) | Alquiler de varias películas | condicionales anidados |
| [13](#13-alquiler-con-promoción) | Alquiler con promoción | condicionales anidados |
| [14](#14-plazo-fijo) | Intereses de un plazo fijo | condicionales anidados |

**Validaciones.** Además de lo que pide cada enunciado, los programas rechazan datos que no tienen sentido (horas negativas, un rectángulo de base 0, más días ausente que días de clase). Es lo que en el seminario se llamaba "evitar que el usuario ingrese" un valor, como en el ejercicio 6.

---

## 1. Salario semanal

El precio por hora en la Constructora "ALTURA SRL" es de $77. Calcular el salario semanal de Juan Pérez a partir de las horas trabajadas. [`ej01-salario-semanal.psc`](ej01-salario-semanal.psc)

```text
Acción SALARIO_SEMANAL es
Ambiente
    Constantes
        PRECIO_HORA = 77
    Variables
        horas, salario: real
Algoritmo
    Escribir("Ingrese la cantidad de horas trabajadas en la semana");
    Leer(horas);
    Si horas < 0 Entonces
        Escribir("La cantidad de horas no puede ser negativa");
    SiNo
        salario := horas * PRECIO_HORA;
        Escribir("Salario semanal: $", salario);
    FinSi
Fin Acción
```

```mermaid
flowchart TD
    A([Inicio]) --> B[/Leer horas/]
    B --> C{horas < 0}
    C -- Sí --> D[/Escribir 'no puede ser negativa'/]
    C -- No --> E[salario := horas * 77]
    E --> F[/Escribir salario/]
    D --> Z([Fin])
    F --> Z
```

| Estado | horas | salario | Resultado |
|---|---|---|---|
| Ei | ? | ? | |
| E1 | 40 | ? | |
| E2 | 40 | 3080 | Salario semanal: $3080 |

## 2. Superficie de un rectángulo

Superficie = b × h. [`ej02-superficie-rectangulo.psc`](ej02-superficie-rectangulo.psc)

```text
Acción SUPERFICIE_RECTANGULO es
Ambiente
    Variables
        base, altura, superficie: real
Algoritmo
    Escribir("Ingrese la base del rectángulo");
    Leer(base);
    Escribir("Ingrese la altura del rectángulo");
    Leer(altura);
    Si base <= 0 O altura <= 0 Entonces
        Escribir("La base y la altura tienen que ser mayores que cero");
    SiNo
        superficie := base * altura;
        Escribir("La superficie del rectángulo es: ", superficie);
    FinSi
Fin Acción
```

```mermaid
flowchart TD
    A([Inicio]) --> B[/Leer base, altura/]
    B --> C{base <= 0 O altura <= 0}
    C -- Sí --> D[/Escribir 'tienen que ser mayores que cero'/]
    C -- No --> E[superficie := base * altura]
    E --> F[/Escribir superficie/]
    D --> Z([Fin])
    F --> Z
```

| Estado | base | altura | superficie | Resultado |
|---|---|---|---|---|
| Ei | ? | ? | ? | |
| E1 | 5 | 3 | ? | |
| E2 | 5 | 3 | 15 | La superficie del rectángulo es: 15 |

## 3. Porcentaje de asistencia

A partir de los días de clase y los días ausente. [`ej03-porcentaje-asistencia.psc`](ej03-porcentaje-asistencia.psc)

Porcentaje = (días de clase − días ausente) × 100 / días de clase. Se valida que haya al menos un día de clase (si no, la división es por cero) y que los ausentes no superen los días de clase.

```text
Acción PORCENTAJE_ASISTENCIA es
Ambiente
    Variables
        diasClase, diasAusente: entero
        porcentaje: real
Algoritmo
    Escribir("Ingrese la cantidad de días de clase");
    Leer(diasClase);
    Escribir("Ingrese la cantidad de días ausente");
    Leer(diasAusente);
    Si diasClase <= 0 Entonces
        Escribir("La cantidad de días de clase tiene que ser mayor que cero");
    SiNo
        Si diasAusente < 0 O diasAusente > diasClase Entonces
            Escribir("Los días ausente tienen que estar entre 0 y ", diasClase);
        SiNo
            porcentaje := (diasClase - diasAusente) * 100 / diasClase;
            Escribir("Porcentaje de asistencia: ", porcentaje, "%");
        FinSi
    FinSi
Fin Acción
```

```mermaid
flowchart TD
    A([Inicio]) --> B[/Leer diasClase, diasAusente/]
    B --> C{diasClase <= 0}
    C -- Sí --> D[/Escribir 'tiene que ser mayor que cero'/]
    C -- No --> E{diasAusente < 0 O diasAusente > diasClase}
    E -- Sí --> F[/Escribir 'entre 0 y diasClase'/]
    E -- No --> G["porcentaje := (diasClase - diasAusente) * 100 / diasClase"]
    G --> H[/Escribir porcentaje/]
    D --> Z([Fin])
    F --> Z
    H --> Z
```

| Estado | diasClase | diasAusente | porcentaje | Resultado |
|---|---|---|---|---|
| Ei | ? | ? | ? | |
| E1 | 20 | 3 | ? | |
| E2 | 20 | 3 | 85 | Porcentaje de asistencia: 85% |

## 4. Total de una compra con IVA

Tres artículos; el total es la suma más el 21 % de IVA. [`ej04-total-compra.psc`](ej04-total-compra.psc)

```text
Acción TOTAL_COMPRA es
Ambiente
    Constantes
        IVA = 0.21
    Variables
        precio1, precio2, precio3, subtotal, iva, total: real
Algoritmo
    Escribir("Ingrese el precio de los tres artículos");
    Leer(precio1, precio2, precio3);
    subtotal := precio1 + precio2 + precio3;
    iva := subtotal * IVA;
    total := subtotal + iva;
    Escribir("Subtotal: $", subtotal, " IVA: $", iva, " Total: $", total);
Fin Acción
```

```mermaid
flowchart TD
    A([Inicio]) --> B[/Leer precio1, precio2, precio3/]
    B --> C[subtotal := precio1 + precio2 + precio3]
    C --> D[iva := subtotal * 0.21]
    D --> E[total := subtotal + iva]
    E --> F[/Escribir subtotal, iva, total/]
    F --> Z([Fin])
```

| Estado | precio1 | precio2 | precio3 | subtotal | iva | total | Resultado |
|---|---|---|---|---|---|---|---|
| Ei | ? | ? | ? | ? | ? | ? | |
| E1 | 100 | 200 | 300 | ? | ? | ? | |
| E2 | 100 | 200 | 300 | 600 | ? | ? | |
| E3 | 100 | 200 | 300 | 600 | 126 | ? | |
| E4 | 100 | 200 | 300 | 600 | 126 | 726 | Total de la compra: $726 |

## 5. Temperatura máxima del mes

Si la temperatura de hoy supera la máxima del mes, se actualiza. [`ej05-temperatura-maxima.psc`](ej05-temperatura-maxima.psc)

```text
Acción TEMPERATURA_MAXIMA es
Ambiente
    Variables
        maxima, hoy: real
Algoritmo
    Escribir("Ingrese la temperatura máxima del mes");
    Leer(maxima);
    Escribir("Ingrese la temperatura medida hoy");
    Leer(hoy);
    Si hoy > maxima Entonces
        maxima := hoy;
        Escribir("Nueva temperatura máxima del mes: ", maxima);
    SiNo
        Escribir("La temperatura máxima del mes sigue siendo: ", maxima);
    FinSi
Fin Acción
```

```mermaid
flowchart TD
    A([Inicio]) --> B[/Leer maxima, hoy/]
    B --> C{hoy > maxima}
    C -- Sí --> D[maxima := hoy]
    D --> E[/Escribir 'Nueva temperatura máxima', maxima/]
    C -- No --> F[/Escribir 'sigue siendo', maxima/]
    E --> Z([Fin])
    F --> Z
```

| Estado | maxima | hoy | Resultado |
|---|---|---|---|
| Ei | ? | ? | |
| E1 | 30 | 35.5 | |
| E2 | 35.5 | 35.5 | Nueva temperatura máxima del mes: 35.5 |

## 6. Fecha correcta

Validar día, mes y año: días hasta 31, meses hasta 12 y años hasta 2022 (el año de la cursada). [`ej06-fecha-correcta.psc`](ej06-fecha-correcta.psc)

Se agregaron los límites inferiores que la guía deja implícitos (día, mes y año desde 1). Como pide el enunciado, no se controla cuántos días tiene cada mes: 31/04 se acepta. Para hacerlo haría falta una tabla de días por mes y el ejercicio 8 para febrero.

```text
Acción FECHA_CORRECTA es
Ambiente
    Variables
        dia, mes, anio: entero
Algoritmo
    Escribir("Ingrese el día, el mes y el año");
    Leer(dia, mes, anio);
    Si dia >= 1 Y dia <= 31 Y mes >= 1 Y mes <= 12 Y anio >= 1 Y anio <= 2022 Entonces
        Escribir("La fecha es correcta");
    SiNo
        Escribir("La fecha es incorrecta");
    FinSi
Fin Acción
```

```mermaid
flowchart TD
    A([Inicio]) --> B[/Leer dia, mes, anio/]
    B --> C{"1 <= dia <= 31 Y 1 <= mes <= 12 Y 1 <= anio <= 2022"}
    C -- Sí --> D[/Escribir 'La fecha es correcta'/]
    C -- No --> E[/Escribir 'La fecha es incorrecta'/]
    D --> Z([Fin])
    E --> Z
```

Las dos pruebas del enunciado:

| Estado | dia | mes | anio | Resultado |
|---|---|---|---|---|
| Ei | ? | ? | ? | |
| E1 | 32 | 4 | 2011 | La fecha es incorrecta |
| E1' | 12 | 12 | 2012 | La fecha es correcta |

## 7. Consumo eléctrico

| Consumo | Precio del kW |
|---|---|
| hasta 200 kW | $0.05 |
| más de 200 y menos de 1000 kW | $0.10 |
| 1000 kW o más | $0.15 |

[`ej07-consumo-electrico.psc`](ej07-consumo-electrico.psc)

```text
Acción CONSUMO_ELECTRICO es
Ambiente
    Variables
        kilowatts, precio, importe: real
Algoritmo
    Escribir("Ingrese los kilowatts consumidos en el mes");
    Leer(kilowatts);
    Si kilowatts < 0 Entonces
        Escribir("El consumo no puede ser negativo");
    SiNo
        Si kilowatts <= 200 Entonces
            precio := 0.05;
        SiNo
            Si kilowatts < 1000 Entonces
                precio := 0.1;
            SiNo
                precio := 0.15;
            FinSi
        FinSi
        importe := kilowatts * precio;
        Escribir("Importe a pagar: $", importe);
    FinSi
Fin Acción
```

```mermaid
flowchart TD
    A([Inicio]) --> B[/Leer kilowatts/]
    B --> C{kilowatts < 0}
    C -- Sí --> D[/Escribir 'no puede ser negativo'/]
    C -- No --> E{kilowatts <= 200}
    E -- Sí --> F[precio := 0.05]
    E -- No --> G{kilowatts < 1000}
    G -- Sí --> H[precio := 0.1]
    G -- No --> I[precio := 0.15]
    F --> J[importe := kilowatts * precio]
    H --> J
    I --> J
    J --> K[/Escribir precio, importe/]
    D --> Z([Fin])
    K --> Z
```

Una prueba por tramo, con los valores del límite:

| kilowatts | precio | importe |
|---|---|---|
| 200 | 0.05 | 10 |
| 500 | 0.10 | 50 |
| 1000 | 0.15 | 150 |

## 8. Año bisiesto

Son bisiestos los múltiplos de 4, salvo los terminados en 00, que solo lo son si también son múltiplos de 400. [`ej08-anio-bisiesto.psc`](ej08-anio-bisiesto.psc)

La condición se arma tal cual se lee: *(múltiplo de 4 y no múltiplo de 100) o múltiplo de 400*.

```text
Acción ANIO_BISIESTO es
Ambiente
    Variables
        anio: entero
Algoritmo
    Escribir("Ingrese un año");
    Leer(anio);
    Si (anio MOD 4 = 0 Y anio MOD 100 <> 0) O anio MOD 400 = 0 Entonces
        Escribir("El año ", anio, " es bisiesto");
    SiNo
        Escribir("El año ", anio, " no es bisiesto");
    FinSi
Fin Acción
```

```mermaid
flowchart TD
    A([Inicio]) --> B[/Leer anio/]
    B --> C{"(anio MOD 4 = 0 Y anio MOD 100 ≠ 0) O anio MOD 400 = 0"}
    C -- Sí --> D[/Escribir 'es bisiesto'/]
    C -- No --> E[/Escribir 'no es bisiesto'/]
    D --> Z([Fin])
    E --> Z
```

| anio | MOD 4 | MOD 100 | MOD 400 | Resultado |
|---|---|---|---|---|
| 2024 | 0 | 24 | 24 | es bisiesto |
| 2023 | 3 | 23 | 23 | no es bisiesto |
| 1900 | 0 | 0 | 300 | no es bisiesto |
| 2000 | 0 | 0 | 0 | es bisiesto |

## 9. Descuento de una compra

A partir de la tarifa total y del monto cobrado. [`ej09-descuento.psc`](ej09-descuento.psc)

Descuento = tarifa − cobrado, y se muestra también en porcentaje. El algoritmo se llama `DescuentoCompra` porque PSeInt no permite una variable con el mismo nombre que el algoritmo.

```text
Acción DESCUENTO_COMPRA es
Ambiente
    Variables
        tarifa, cobrado, descuento, porcentaje: real
Algoritmo
    Escribir("Ingrese la tarifa total y el monto cobrado");
    Leer(tarifa, cobrado);
    Si tarifa <= 0 O cobrado < 0 O cobrado > tarifa Entonces
        Escribir("Datos incorrectos");
    SiNo
        descuento := tarifa - cobrado;
        porcentaje := descuento * 100 / tarifa;
        Escribir("Descuento: $", descuento, " (", porcentaje, "%)");
    FinSi
Fin Acción
```

```mermaid
flowchart TD
    A([Inicio]) --> B[/Leer tarifa, cobrado/]
    B --> C{tarifa <= 0 O cobrado < 0 O cobrado > tarifa}
    C -- Sí --> D[/Escribir 'Datos incorrectos'/]
    C -- No --> E[descuento := tarifa - cobrado]
    E --> F[porcentaje := descuento * 100 / tarifa]
    F --> G[/Escribir descuento, porcentaje/]
    D --> Z([Fin])
    G --> Z
```

| Estado | tarifa | cobrado | descuento | porcentaje | Resultado |
|---|---|---|---|---|---|
| Ei | ? | ? | ? | ? | |
| E1 | 1000 | 800 | ? | ? | |
| E2 | 1000 | 800 | 200 | 20 | Descuento: $200 (20%) |

## 10. Dólares a pesos

[`ej10-dolares-a-pesos.psc`](ej10-dolares-a-pesos.psc). La cotización se pide como dato porque cambia todos los días; en la versión de 2022 estaba fija en 367.

```text
Acción DOLARES_A_PESOS es
Ambiente
    Variables
        dolares, cotizacion, pesos: real
Algoritmo
    Escribir("Ingrese la cantidad de dólares y la cotización");
    Leer(dolares, cotizacion);
    Si dolares < 0 O cotizacion <= 0 Entonces
        Escribir("Datos incorrectos");
    SiNo
        pesos := dolares * cotizacion;
        Escribir("US$", dolares, " equivalen a $", pesos);
    FinSi
Fin Acción
```

```mermaid
flowchart TD
    A([Inicio]) --> B[/Leer dolares, cotizacion/]
    B --> C{dolares < 0 O cotizacion <= 0}
    C -- Sí --> D[/Escribir 'Datos incorrectos'/]
    C -- No --> E[pesos := dolares * cotizacion]
    E --> F[/Escribir pesos/]
    D --> Z([Fin])
    F --> Z
```

| Estado | dolares | cotizacion | pesos | Resultado |
|---|---|---|---|---|
| Ei | ? | ? | ? | |
| E1 | 10 | 1000 | ? | |
| E2 | 10 | 1000 | 10000 | US$10 equivalen a $10000 |

## 11. Alquiler de una película

El alquiler cuesta $90; de lunes a jueves tiene un 15 % de descuento. [`ej11-alquiler-pelicula.psc`](ej11-alquiler-pelicula.psc)

El día se ingresa como número (1 = lunes … 7 = domingo). El ejemplo de la cátedra lo leía como texto (`dia = 'Lunes' V dia = 'Martes' …`): con texto, escribir "miercoles" sin tilde o "lunes" en minúscula cobraba el precio sin descuento sin avisar. Con un número, cualquier valor fuera de 1 a 7 se detecta.

```text
Acción ALQUILER_PELICULA es
Ambiente
    Constantes
        COSTO_ALQUILER = 90
        DESCUENTO = 0.15
    Variables
        dia: entero
        total: real
Algoritmo
    Escribir("Ingrese el día del alquiler (1 = lunes ... 7 = domingo)");
    Leer(dia);
    Si dia < 1 O dia > 7 Entonces
        Escribir("El día tiene que estar entre 1 y 7");
    SiNo
        Si dia <= 4 Entonces
            total := COSTO_ALQUILER - COSTO_ALQUILER * DESCUENTO;
        SiNo
            total := COSTO_ALQUILER;
        FinSi
        Escribir("Costo total a abonar: $", total);
    FinSi
Fin Acción
```

```mermaid
flowchart TD
    A([Inicio]) --> B[/Leer dia/]
    B --> C{dia < 1 O dia > 7}
    C -- Sí --> D[/Escribir 'entre 1 y 7'/]
    C -- No --> E{"dia <= 4 (lunes a jueves)"}
    E -- Sí --> F[total := 90 - 90 * 0.15]
    E -- No --> G[total := 90]
    F --> H[/Escribir total/]
    G --> H
    D --> Z([Fin])
    H --> Z
```

| dia | total |
|---|---|
| 1 (lunes) | 76.5 |
| 6 (sábado) | 90 |

## 12. Alquiler de varias películas

El ejercicio 11, ingresando el día y la cantidad de películas. [`ej12-alquiler-varias-peliculas.psc`](ej12-alquiler-varias-peliculas.psc)

```text
Acción ALQUILER_VARIAS_PELICULAS es
Ambiente
    Constantes
        COSTO_ALQUILER = 90
        DESCUENTO = 0.15
    Variables
        dia, cantidad: entero
        total: real
Algoritmo
    Escribir("Ingrese el día (1 a 7) y la cantidad de películas");
    Leer(dia, cantidad);
    Si dia < 1 O dia > 7 O cantidad < 1 Entonces
        Escribir("Datos incorrectos");
    SiNo
        total := COSTO_ALQUILER * cantidad;
        Si dia <= 4 Entonces
            total := total - total * DESCUENTO;
        FinSi
        Escribir("Costo total a abonar: $", total);
    FinSi
Fin Acción
```

```mermaid
flowchart TD
    A([Inicio]) --> B[/Leer dia, cantidad/]
    B --> C{dia < 1 O dia > 7 O cantidad < 1}
    C -- Sí --> D[/Escribir 'Datos incorrectos'/]
    C -- No --> E[total := 90 * cantidad]
    E --> F{dia <= 4}
    F -- Sí --> G[total := total - total * 0.15]
    F -- No --> H[/Escribir total/]
    G --> H
    D --> Z([Fin])
    H --> Z
```

| Estado | dia | cantidad | total | Resultado |
|---|---|---|---|---|
| Ei | ? | ? | ? | |
| E1 | 4 | 2 | ? | |
| E2 | 4 | 2 | 180 | |
| E3 | 4 | 2 | 153 | Costo total a abonar: $153 |

## 13. Alquiler con promoción

El ejercicio 12 con una promoción: llevando 3 o más películas de lunes a jueves, se descuentan $75 del total. [`ej13-alquiler-con-promocion.psc`](ej13-alquiler-con-promocion.psc)

Primero se aplica el 15 % y después se restan los $75, en el orden en que lo enuncia la guía. Al revés, el total sería distinto: (270 − 75) × 0.85 = 165.75 en lugar de 270 × 0.85 − 75 = 154.5.

```text
Acción ALQUILER_CON_PROMOCION es
Ambiente
    Constantes
        COSTO_ALQUILER = 90
        DESCUENTO = 0.15
        PROMOCION = 75
    Variables
        dia, cantidad: entero
        total: real
Algoritmo
    Escribir("Ingrese el día (1 a 7) y la cantidad de películas");
    Leer(dia, cantidad);
    Si dia < 1 O dia > 7 O cantidad < 1 Entonces
        Escribir("Datos incorrectos");
    SiNo
        total := COSTO_ALQUILER * cantidad;
        Si dia <= 4 Entonces
            total := total - total * DESCUENTO;
            Si cantidad >= 3 Entonces
                total := total - PROMOCION;
            FinSi
        FinSi
        Escribir("Costo total a abonar: $", total);
    FinSi
Fin Acción
```

```mermaid
flowchart TD
    A([Inicio]) --> B[/Leer dia, cantidad/]
    B --> C{dia < 1 O dia > 7 O cantidad < 1}
    C -- Sí --> D[/Escribir 'Datos incorrectos'/]
    C -- No --> E[total := 90 * cantidad]
    E --> F{dia <= 4}
    F -- No --> K[/Escribir total/]
    F -- Sí --> G[total := total - total * 0.15]
    G --> H{cantidad >= 3}
    H -- Sí --> I[total := total - 75]
    H -- No --> K
    I --> K
    D --> Z([Fin])
    K --> Z
```

| Estado | dia | cantidad | total | Resultado |
|---|---|---|---|---|
| Ei | ? | ? | ? | |
| E1 | 2 | 3 | ? | |
| E2 | 2 | 3 | 270 | |
| E3 | 2 | 3 | 229.5 | |
| E4 | 2 | 3 | 154.5 | Costo total a abonar: $154.5 |

Con 2 películas un martes no hay promoción ($153), y con 3 un viernes no hay ningún descuento ($270).

## 14. Plazo fijo

Intereses de un plazo fijo en pesos. [`ej14-plazo-fijo.psc`](ej14-plazo-fijo.psc)

- El plazo va de 30 días (1 mes) a 12 meses.
- El monto mínimo es de $1000.
- La tasa es del 3 % mensual por menos de 4 meses y del 5 % por más.

**Interpretación.** La guía dice "por más" sin aclarar qué pasa con 4 meses justos. El [ejemplo resuelto en clase](../../docs/catedra/introduccion-isi) usa `meses >= 4` para el 5 %, y así quedó.

El ejemplo del enunciado ($5000 a 6 meses → $1500 de interés) se usa tal cual como prueba.

```text
Acción PLAZO_FIJO es
Ambiente
    Constantes
        MONTO_MINIMO = 1000
        PLAZO_MINIMO = 1
        PLAZO_MAXIMO = 12
        TASA_CORTA = 0.03
        TASA_LARGA = 0.05
    Variables
        dinero, tasa, interes: real
        meses: entero
Algoritmo
    Escribir("Ingrese el dinero a invertir");
    Leer(dinero);
    Si dinero < MONTO_MINIMO Entonces
        Escribir("El monto mínimo para un plazo fijo es de $1000. Operación cancelada");
    SiNo
        Escribir("Ingrese la cantidad de meses del plazo fijo");
        Leer(meses);
        Si meses < PLAZO_MINIMO O meses > PLAZO_MAXIMO Entonces
            Escribir("El plazo tiene que estar entre 1 y 12 meses. Operación cancelada");
        SiNo
            Si meses < 4 Entonces
                tasa := TASA_CORTA;
            SiNo
                tasa := TASA_LARGA;
            FinSi
            interes := dinero * tasa * meses;
            Escribir("Intereses generados: $", interes);
            Escribir("Total al finalizar el plazo: $", dinero + interes);
        FinSi
    FinSi
Fin Acción
```

```mermaid
flowchart TD
    A([Inicio]) --> B[/Leer dinero/]
    B --> C{dinero < 1000}
    C -- Sí --> D[/Escribir 'monto mínimo $1000'/]
    C -- No --> E[/Leer meses/]
    E --> F{meses < 1 O meses > 12}
    F -- Sí --> G[/Escribir 'entre 1 y 12 meses'/]
    F -- No --> H{meses < 4}
    H -- Sí --> I[tasa := 0.03]
    H -- No --> J[tasa := 0.05]
    I --> K[interes := dinero * tasa * meses]
    J --> K
    K --> L[/Escribir interes, dinero + interes/]
    D --> Z([Fin])
    G --> Z
    L --> Z
```

| Estado | dinero | meses | tasa | interes | Resultado |
|---|---|---|---|---|---|
| Ei | ? | ? | ? | ? | |
| E1 | 5000 | ? | ? | ? | |
| E2 | 5000 | 6 | ? | ? | |
| E3 | 5000 | 6 | 0.05 | ? | |
| E4 | 5000 | 6 | 0.05 | 1500 | Intereses generados: $1500, total $6500 |

Otros casos probados: $2000 a 3 meses → 3 %, $180; $1000 a 4 meses → 5 %, $200; $999 → se cancela sin pedir el plazo; 13 meses → se cancela.
