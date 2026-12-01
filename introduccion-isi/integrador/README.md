# Trabajo integrador: Maxikiosco

Proyecto integrador grupal del módulo Introducción a ISI. Corresponde al **escenario 2** de los [escenarios de la cátedra](../../docs/catedra/introduccion-isi/Escenarios%20del%20trabajo%20integrador.pdf).

**Grupo 2, comisión 7**, a cargo del profesor Carlos Ángel Ferrero. Integrantes:

- Juan Amaro Arce Viuela
- Ariana Belén Beretta
- Tiago Valentín Escalante Mongelos
- Braian Leonel Wolkowyski
- Elías Zurlo Mora

La entrega original (informe con análisis, pseudocódigo, archivo de PSeInt y diagrama de flujo hecho en Visio) está en [`entrega-2022/introduccion-isi/trabajo-integrador-grupo-2`](../../entrega-2022/introduccion-isi/trabajo-integrador-grupo-2).

## Planteo

> La cadena de Maxikioscos desea saber si debe dar vuelto a sus clientes en función al valor del producto que vende. Si el cliente compra un producto determinado X y lo paga con un billete de $1.000, el sistema compara el precio del producto con el billete y en caso de ser menor o igual emite un mensaje donde se muestre el nombre del producto, el precio, y la leyenda "El dinero alcanza para el pago", en caso contrario mostrar la leyenda "Pagar con un billete más grande, el precio del producto es:" (indicar el precio del producto).

## Análisis

| Dato | Tipo | Qué representa |
|---|---|---|
| `billete` | constante, 1000 | el billete con el que paga el cliente |
| `producto` | carácter | nombre del producto |
| `precio` | real | precio del producto |
| `vuelto` | real | lo que hay que devolver (agregado en esta versión) |

**Salida:** el mensaje que dice si el billete alcanza, con el nombre y el precio del producto, y el vuelto cuando corresponde.

## Pseudocódigo

```text
Acción MAXIKIOSCO es
{Recibe el nombre y el precio de un producto y, para un pago con un billete de $1000,
 informa si el dinero alcanza y cuánto vuelto hay que dar.}
Ambiente
    Constantes
        BILLETE = 1000
    Variables
        producto: carácter
        precio, vuelto: real
Algoritmo
    Escribir("Ingrese el nombre del producto");
    Leer(producto);
    Escribir("Ingrese el precio del producto");
    Leer(precio);
    Si precio <= 0 Entonces
        Escribir("El precio tiene que ser mayor que cero");
    SiNo
        Si precio <= BILLETE Entonces
            vuelto := BILLETE - precio;
            Escribir("Producto: ", producto, " - Precio: $", precio);
            Escribir("El dinero alcanza para el pago");
            Si vuelto > 0 Entonces
                Escribir("Vuelto a entregar: $", vuelto);
            SiNo
                Escribir("Pago justo, no hay vuelto");
            FinSi
        SiNo
            Escribir("Pagar con un billete más grande, el precio del producto es: $", precio);
        FinSi
    FinSi
Fin Acción
```

## Diagrama de flujo

```mermaid
flowchart TD
    A([Inicio]) --> B[billete := 1000]
    B --> C[/Leer producto, precio/]
    C --> D{precio <= 0}
    D -- Sí --> E[/Escribir 'tiene que ser mayor que cero'/]
    D -- No --> F{precio <= billete}
    F -- No --> G[/Escribir 'Pagar con un billete más grande', precio/]
    F -- Sí --> H[vuelto := billete - precio]
    H --> I[/Escribir producto, precio, 'El dinero alcanza para el pago'/]
    I --> J{vuelto > 0}
    J -- Sí --> K[/Escribir vuelto/]
    J -- No --> L[/Escribir 'Pago justo, no hay vuelto'/]
    E --> Z([Fin])
    G --> Z
    K --> Z
    L --> Z
```

## Prueba de escritorio

| Estado | producto | precio | vuelto | Resultado |
|---|---|---|---|---|
| Ei | ? | ? | ? | |
| E1 | Alfajor | ? | ? | |
| E2 | Alfajor | 350 | ? | |
| E3 | Alfajor | 350 | 650 | El dinero alcanza para el pago. Vuelto a entregar: $650 |

| producto | precio | Resultado |
|---|---|---|
| Fernet 750ml | 1000 | El dinero alcanza para el pago. Pago justo, no hay vuelto |
| Vino | 1500 | Pagar con un billete más grande, el precio del producto es: $1500 |
| Chicle | 0 | El precio tiene que ser mayor que cero |

El caso de $1000 justos es el que importa: la consigna dice "menor o igual". Los dos borradores anteriores a la entrega (`proyecto integrador (pseint).psc` y `… pt2.psc`) comparaban con `<` y `>`, y para un precio de $1000 pedían un billete más grande. La versión que entregó el grupo ya usaba `<=`.

## Cambios respecto de la entrega

| Entrega | Esta versión | Por qué |
|---|---|---|
| `pago= 1000;` | `billete <- 1000;` | `=` como asignación solo funciona con el perfil Flexible de PSeInt; `<-` funciona con cualquiera. El nombre `billete` describe mejor el dato. |
| El nombre del producto en `x` | `producto` | nombre descriptivo |
| No muestra el vuelto | Muestra el vuelto, o "pago justo" si es cero | el planteo empieza con "desea saber si debe dar vuelto" |
| Acepta precio 0 o negativo | Lo rechaza | un precio así no tiene sentido |
