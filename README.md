# Seminario de Ingreso 2022: UTN FRRe

[![CI](https://github.com/wolkowyski/seminario-ingreso-2022/actions/workflows/ci.yml/badge.svg)](https://github.com/wolkowyski/seminario-ingreso-2022/actions/workflows/ci.yml)
[![PSeInt](https://img.shields.io/badge/PSeInt-20250314-2E86C1)](https://pseint.sourceforge.net/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

Trabajos del **Seminario Universitario de Ingreso** a Ingeniería en Sistemas de Información (UTN, Facultad Regional Resistencia), 2.º turno, comisión ISI 7. El seminario se cursó entre fines de 2022 y febrero de 2023. Es el comienzo de la carrera: los primeros algoritmos, en PSeInt.

- **Introducción a ISI:**
  - la [guía de ejercicios](introduccion-isi/guia) resuelta completa: 14 problemas, cada uno con pseudocódigo, diagrama de flujo y prueba de escritorio;
  - los [programas de práctica](introduccion-isi/practica) corregidos;
  - el [trabajo integrador grupal](introduccion-isi/integrador) (Maxikiosco).
- **Comunicación Lingüística:** los [trabajos de los talleres](comunicacion-linguistica) sobre lectura y escritura.

Todos los programas se ejecutan en GitHub Actions con el intérprete oficial de PSeInt, y su salida se compara con la esperada.

![El ejercicio 14 de la guía en PSeInt y su ejecución con el ejemplo del enunciado, el Maxikiosco dando el vuelto y las pruebas pasando](docs/capturas/plazo-fijo-y-pruebas.png)

## Contenido

```text
seminario-ingreso-2022/
├── introduccion-isi/
│   ├── guia/                  ejercicios 1 a 14 (.psc) y README con acción, diagrama y prueba de escritorio
│   ├── practica/              los programas de los talleres, corregidos
│   ├── integrador/            el Maxikiosco del grupo 2, con su análisis
│   └── tests/                 casos de prueba y scripts para correrlos
├── comunicacion-linguistica/  índice de los talleres y el taller 2 transcripto
├── entrega-2022/              lo entregado en el seminario, sin cambios (tag entrega-2022)
└── docs/catedra/              guía de ejercicios, escenarios del integrador y consignas
```

## Cómo ejecutarlo

### En PSeInt

Abrir cualquier `.psc` con [PSeInt](https://pseint.sourceforge.net/) y ejecutarlo. Los programas mantenidos funcionan con el perfil Flexible y también con el Estricto; los de `entrega-2022/` necesitan el perfil **Flexible**, que es el que se usaba en el seminario (el integrador asigna con `=`).

### Las pruebas, con Docker

```bash
docker run --rm -v "$PWD:/repo" -w /repo buildpack-deps:noble-curl \
  bash -c "introduccion-isi/tests/get-pseint.sh && introduccion-isi/tests/run-tests.sh"
```

En Windows con Git Bash, anteponer `MSYS_NO_PATHCONV=1`. En Linux alcanza con correr los dos scripts directamente.

`get-pseint.sh` descarga PSeInt 20250314 para Linux desde SourceForge, verifica su SHA-256 y lo descomprime en `.pseint/`. No instala nada en el sistema. Después `run-tests.sh` hace dos cosas:

1. **Sintaxis.** Carga cada programa sin ejecutarlo:
   - los mantenidos, con el perfil Estricto de PSeInt y con el Flexible exigiendo además definir e inicializar las variables, terminar cada instrucción con `;` y asignar con `<-`;
   - los de la entrega, con el perfil Flexible tal cual.
2. **Comportamiento.** Ejecuta cada caso de [`tests/casos`](introduccion-isi/tests/casos): le pasa las entradas del `.in` y compara la salida con el `.out`.

```mermaid
flowchart LR
    G["get-pseint.sh<br/>PSeInt 20250314<br/>verificado con SHA-256"] --> S
    M["20 programas mantenidos"] -->|"perfil Estricto y<br/>Flexible exigente"| S{{"1. Sintaxis<br/>32 programas, --norun"}}
    E["12 programas de la entrega"] -->|"perfil Flexible"| S
    S --> B{{"2. Comportamiento<br/>52 casos .in → .out<br/>de los mantenidos"}}
    B --> R(["84 passed, 0 failed<br/>o FAIL con el diff"])
```

Son 32 programas (20 mantenidos y 12 de la entrega) y 52 casos. Los valores de los casos son los de las pruebas de escritorio de los README, incluidos los ejemplos que da la guía (la fecha 32/04/2011 y el plazo fijo de $5000 a 6 meses).

## Qué cambió respecto de la entrega

Lo entregado está intacto en `entrega-2022/`. Las versiones mantenidas corrigen lo que estaba mal y completan lo que faltaba:

- **Errores corregidos:**
  - un día mal escrito ("Vienres");
  - una variable definida con un nombre y usada con otro;
  - divisiones por cero;
  - un programa llamado "triángulo" que calculaba un rectángulo;
  - los borradores del integrador, que con un precio de $1000 justos pedían un billete más grande.

  El detalle está en [`practica/README.md`](introduccion-isi/practica/README.md).
- **La guía completa.** En la entrega estaban resueltos los ejercicios 2, 3 y 10; ahora están los 14, con pseudocódigo, diagrama de flujo y prueba de escritorio, como pedía la consigna.
- **El integrador** muestra el vuelto y rechaza precios inválidos ([detalle](introduccion-isi/integrador/README.md#cambios-respecto-de-la-entrega)).

## Sobre la codificación de los `.psc`

PSeInt para Windows guarda los archivos en ISO-8859-1 con fin de línea CRLF, mientras que GitHub y la mayoría de las herramientas actuales trabajan en UTF-8. [`.gitattributes`](.gitattributes) usa `working-tree-encoding` para que los `.psc` estén bien en los dos lados:

- en el repositorio están en UTF-8, que es lo que muestra GitHub;
- al clonar con Git, se escriben en ISO-8859-1 con CRLF, que es lo que espera PSeInt.

Al clonar, los originales de `entrega-2022/` quedan byte a byte iguales a los entregados. El botón **Download ZIP** de GitHub no aplica esta conversión y baja los `.psc` en UTF-8. Para abrirlos en PSeInt sin problemas con los acentos, conviene clonar el repositorio o bajar los zips de la [última release](https://github.com/wolkowyski/seminario-ingreso-2022/releases/latest):

- `seminario-ingreso-2022-programas-pseint.zip`: los 20 programas mantenidos (guía, práctica e integrador);
- `seminario-ingreso-2022-entrega-original.zip`: la entrega original tal cual.

Los arma GitHub Actions al publicar cada versión ([`release.yml`](.github/workflows/release.yml)): primero corre las pruebas, después [`check-encoding.sh`](introduccion-isi/tests/check-encoding.sh) confirma que los `.psc` están en ISO-8859-1 con CRLF y, por último, compara cada archivo del zip con el del repositorio. `SHA256SUMS` tiene el hash de cada zip. El CI también corre `check-encoding.sh` en cada push.

## Límites

- **Lo que se prueba son los `.psc`.** El pseudocódigo con el formato de la cátedra (`Acción … es`), los diagramas de flujo y las pruebas de escritorio de los README no se ejecutan: los revisé a mano. Los casos de prueba usan los mismos valores que esas pruebas de escritorio y dan los mismos resultados.
- **Las pruebas usan PSeInt para Linux.** Es la misma versión (20250314) que la de Windows, pero en Windows no hay pruebas automáticas.
- **Si en un `Leer` numérico se escribe una letra, PSeInt corta** con `ERROR 120: No coinciden los tipos`. Los programas validan rangos (horas negativas, divisor cero, día fuera de 1 a 7), pero no ese caso.
- **La entrega original no se corrige.** De los programas de `entrega-2022/` solo se comprueba que carguen con el perfil Flexible. Sus errores (los de la tabla de [`practica/README.md`](introduccion-isi/practica/README.md)) siguen ahí a propósito.
- **El ejercicio 6 controla solo lo que pide la guía:** día hasta 31, mes hasta 12 y año hasta 2022. No sabe cuántos días tiene cada mes, así que el 31/04 lo da por correcto.
- **Del taller 4 de Comunicación Lingüística no quedó copia:** era un muro de Padlet grupal.

## Matemática y Física

El módulo de Matemática y Física también fue parte del seminario, pero no está acá: lo que quedó guardado son las consignas de la cátedra y apuntes de clase, no trabajos propios.

## Licencia

El código es [MIT](LICENSE). El material de `docs/catedra/` pertenece a la cátedra del seminario y se incluye como referencia de las consignas.
