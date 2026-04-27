Algoritmo Calcular_notas
		
		Dimension codigos[10], inasis[10]
		Dimension nombres[10]
		Dimension nota1[10], nota2[10], nota3[10], notaF[10]
		
		Definir opcion, i Como Entero
		Definir promedio Como Real
		
		
		nombres[1] <- "Pedro"
		nombres[2] <- "Maria"
		nombres[3] <- "Juan"
		nombres[4] <- "Luisa"
		nombres[5] <- "Carlos"
		nombres[6] <- "Ana"
		nombres[7] <- "Sofia"
		nombres[8] <- "Diego"
		nombres[9] <- "Valentina"
		nombres[10] <- "Andres"
		
		Para i <- 1 Hasta 10 Hacer
			codigos[i] <- i
		FinPara
		
		nota1[1] <-  4;     nota2[1] <-  3.5; nota3[1] <-  5;    inasis[1] <-  8
		nota1[2] <-  3;     nota2[2] <-  4;   nota3[2] <-  4.5;  inasis[2] <-  12
		nota1[3] <-  2.5;   nota2[3] <-  3;   nota3[3] <-  3.5;  inasis[3] <-  16
		nota1[4] <-  5;     nota2[4] <-  4.5; nota3[4] <-  4;    inasis[4] <-  5
		nota1[5] <-  3.5;   nota2[5] <-  3;   nota3[5] <-  4;    inasis[5] <-  10
		nota1[6] <-  4;     nota2[6] <-  4;   nota3[6] <-  4;    inasis[6] <-  0
		nota1[7] <-  2;     nota2[7] <-  3;   nota3[7] <-  2.5;  inasis[7] <-  14
		nota1[8] <-  5;     nota2[8] <-  5;   nota3[8] <-  5;    inasis[8] <-  2
		nota1[9] <-  3;     nota2[9] <-  2.5; nota3[9] <-  3.5;  inasis[9] <-  15
		nota1[10] <- 4.5;   nota2[10] <- 4;  nota3[10] <- 4.5; inasis[10] <-  7
		
		
		
		Repetir 
			Escribir "------MENÚ------"
			Escribir "1. Registrar estudiantes"
			Escribir "2. Registrar inasistencias"
			Escribir "3. Mostrar listado"
			Escribir "4. Calcular nota final"
			Escribir "5. Salir"
			Leer opcion
			
			Segun opcion Hacer
				
				1:
					Para i <- 1 Hasta 10 Hacer
						Escribir "Codigo:"
						Leer codigos[i]
						Escribir "Nombre:"
						Leer nombres[i]
						Escribir "Nota1:"
						Leer nota1[i]
						Escribir "Nota2:"
						Leer nota2[i]
						Escribir "Nota3:"
						Leer nota3[i]
					FinPara
					
				2:
					Para i <- 1 Hasta 10 Hacer
						Escribir "Inasistencias de ", nombres[i]
						Leer inasis[i]
					FinPara
					
				3:
					Escribir " COD   NOMBRE  P1  P2  P3  INAS"
					Para i <- 1 Hasta 10 Hacer
						Escribir codigos[i], " ", nombres[i], " ",nota1[i], " ", nota2[i], " ", nota3[i], " ", inasis[i]
					FinPara
					
				4:
					Escribir "COD  NOMBRE  P1  P2  P3  INAS  FINAL"
					Para i <- 1 Hasta 10 Hacer
						promedio <- (nota1[i] + nota2[i] + nota3[i]) / 3
						
						Si inasis[i] >= 10 Y inasis[i] < 15 Entonces
							notaF[i] <- promedio - 0.5
						Sino
							Si inasis[i] >= 15 Entonces
								notaF[i] <- promedio - 1
							Sino
								notaF[i] <- promedio
							FinSi
						FinSi
						 
						Escribir codigos[i], " ",  nombres[i], " ",nota1[i], " ", nota2[i], " ", nota3[i], " ",inasis[i], " ", notaF[i]
					FinPara
					
			FinSegun
			
		Hasta Que opcion = 5
	
FinAlgoritmo
