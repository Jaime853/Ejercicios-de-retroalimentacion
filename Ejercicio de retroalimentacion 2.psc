SubProceso MostrarBienvenida
	Escribir "======================================="
	Escribir "SISTEMA DE CALCULO DE CALIFICACIONES"
	Escribir "======================================="
FinSubProceso


Funcion promedio <- CalcularPromedio(saber, saberHacer, ser)
	promedio <- (saber * 0.40) + (saberHacer * 0.50) + (ser * 0.10)
FinFuncion


Funcion estado <- DeterminarEstado(promedio)
	Si promedio >= 70 Entonces
		estado <- "Aprobado"
	SiNo
		estado <- "No aprobado"
	FinSi
FinFuncion


SubProceso MostrarResultado(nombre, saber, saberHacer, ser, promedio, estado)
	Escribir ""
	Escribir "===== RESULTADO ACADEMICO ====="
	Escribir "Nombre del estudiante: ", nombre
	Escribir "Calificacion de Saber: ", saber
	Escribir "Calificacion de Saber Hacer: ", saberHacer
	Escribir "Calificacion de Ser y Convivir: ", ser
	Escribir "Promedio Final: ", promedio
	Escribir "Estado: ", estado
FinSubProceso


Algoritmo SistemaCalificaciones
	
	Definir nombre Como Caracter
	Definir saber, saberHacer, ser Como Real
	Definir promedio Como Real
	Definir estado Como Caracter
	
	MostrarBienvenida
	
	Escribir "Ingrese el nombre del estudiante:"
	Leer nombre
	
	Escribir "Ingrese la calificacion de Saber:"
	Leer saber
	
	Escribir "Ingrese la calificacion de Saber Hacer:"
	Leer saberHacer
	
	Escribir "Ingrese la calificacion de Ser y Convivir:"
	Leer ser
	
	promedio <- CalcularPromedio(saber, saberHacer, ser)
	
	estado <- DeterminarEstado(promedio)
	
	MostrarResultado(nombre, saber, saberHacer, ser, promedio, estado)
	
FinAlgoritmo
