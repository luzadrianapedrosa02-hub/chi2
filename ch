# Crear base de datos con 100 registros y 5 variables cualitativas

ID <- 1:100

Carrera <- c(
  "Ingeniería", "Medicina", "Derecho", "Arquitectura", "Administración"
)

Turno <- c(
  "Matutino", "Mixto", "Vespertino"
)

Transporte <- c(
  "Autobús", "Auto", "Caminando", "Bicicleta", "Moto"
)

Frecuencia <- c(
  "Diaria", 
  "3 veces por semana", 
  "Solo antes de exámenes"
)

RedSocial <- c(
  "Instagram", "TikTok", "Facebook", "X", "YouTube"
)

# Generar datos repetidos hasta completar 100 registros
base_datos <- data.frame(
  ID = ID,
  Carrera = rep(Carrera, length.out = 100),
  Turno = rep(Turno, length.out = 100),
  Transporte = rep(Transporte, length.out = 100),
  Frecuencia_Estudio = rep(Frecuencia, length.out = 100),
  Red_Social = rep(RedSocial, length.out = 100)
)

# Ver primeras filas
head(base_datos)

# Guardar en archivo Excel
install.packages("writexl")   # Solo la primera vez
library(writexl)

write_xlsx(base_datos, "base_datos_estudiantes.xlsx")

# Guardar también como CSV (opcional)
write.csv(base_datos,
          "base_datos_estudiantes.csv",
          row.names = FALSE)

# Mostrar estructura
str(base_datos)



View(base_datos)
summary(base_datos)


tab <- table(base_datos$Carrera, base_datos$Frecuencia_Estudio)
tab
chisq.test(tab)

prop_fila <- prop.table(tab, 1) * 100
prop_fila_df <- as.data.frame.matrix(round(prop_fila, 1))
prop_fila_df
