Algoritmo SistemaTarifasTransporte
	
    Definir ruta Como Entero
    Definir pasajeros Como Entero
    Definir tarifa, subtotal, descuento, total Como Real
	
    MostrarRutas
	
    Escribir "Seleccione una ruta (1-3): "
    Leer ruta
	
    Escribir "Ingrese el número de pasajeros: "
    Leer pasajeros
	
    tarifa <- ObtenerTarifa(ruta)
	
    subtotal <- CalcularTotal(tarifa, pasajeros)
	
    Si pasajeros >= 5 Entonces
        descuento <- subtotal * 0.10
    Sino
        descuento <- 0
    FinSi
	
    total <- subtotal - descuento

	
	 Escribir "===== BOLETO DE VIAJE ====="
	 
	 Segun ruta Hacer
		 1:
			 Escribir "Ruta: Jalpan - Querétaro"
		 2:
			 Escribir "Ruta: Jalpan - Pinal de Amoles"
		 3:
			 Escribir "Ruta: Jalpan - Landa de Matamoros"
		 De Otro Modo:
			 Escribir "Ruta no válida"
	 FinSegun
	 
	 Escribir "Pasajeros: ", pasajeros
	 Escribir "Subtotal: $", subtotal
	 Escribir "Descuento: $", descuento
	 Escribir "Total a pagar: $", total

FinAlgoritmo



SubProceso MostrarRutas

Escribir "===== RUTAS DISPONIBLES ====="
Escribir "1. Jalpan - Querétaro ($300)"
Escribir "2. Jalpan - Pinal de Amoles ($150)"
Escribir "3. Jalpan - Landa de Matamoros ($100)"

FinSubProceso



Funcion tarifa <- ObtenerTarifa(ruta)
	
    Segun ruta Hacer
        1:
            tarifa <- 300
        2:
            tarifa <- 150
        3:
            tarifa <- 100
        De Otro Modo:
            tarifa <- 0
    FinSegun
	
FinFuncion


Funcion total <- CalcularTotal(tarifa, pasajeros)
	
    total <- tarifa * pasajeros
	
FinFuncion