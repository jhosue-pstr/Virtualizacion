# Pruebas de Funcionamiento

## 1. Prueba de Login en WordPress

### Procedimiento
1. Navegar a http://comercial-nova-alb-2127211148.us-east-1.elb.amazonaws.com/wp-admin
2. Ingresar credenciales:
   - Usuario: `admin`
   - Contraseña: `Admin12345`
3. Hacer clic en "Log In"

### Resultado Esperado
- Redirección al dashboard de WordPress
- Visualización del panel de administración

### Resultado Obtenido
- ✅ Login exitoso
- ✅ Dashboard cargado correctamente

### Evidencia
Captura de pantalla: `capturas_servicios/wp-login-success.png`

---

## 2. Prueba de Publicación de Contenido

### Procedimiento
1. Desde el dashboard, ir a **Entradas → Añadir nueva**
2. Escribir título: "Bienvenidos a Comercial Nova"
3. Escribir contenido con texto de prueba
4. Subir una imagen de prueba
5. Hacer clic en **Publicar**

### Resultado Esperado
- Entrada publicada exitosamente
- Visible en el frontend del sitio

### Resultado Obtenido
- ✅ Publicación exitosa
- ✅ Contenido visible en el frontend

### Evidencia
Capturas: `capturas_servicios/wp-post-editor.png`, `capturas_servicios/wp-post-frontend.png`

---

## 3. Prueba de Conectividad a RDS desde EC2

### Procedimiento
```bash
mysql -h comercial-nova-db.cbmfksc9tota.us-east-1.rds.amazonaws.com -u admin -p -e "SHOW DATABASES;"
```

### Resultado Esperado
- Conexión exitosa a la base de datos
- Listado de bases de datos incluyendo `wordpress`

### Resultado Obtenido
- ✅ Conexión exitosa

### Evidencia
Captura de pantalla: `capturas_servicios/rds-connection-test.png`

---

## 4. Prueba de S3 desde EC2

### Procedimiento
```bash
echo "Test file" > /tmp/test.txt
aws s3 cp /tmp/test.txt s3://comercial-nova-media/test.txt
aws s3 ls s3://comercial-nova-media/
```

### Resultado Esperado
- Archivo subido exitosamente
- Listado del bucket muestra el archivo

### Resultado Obtenido
- ✅ Escritura exitosa
- ✅ Lectura exitosa

### Evidencia
Captura de pantalla: `capturas_servicios/s3-read-write-test.png`

---

## 5. Prueba de Health Check del ALB

### Procedimiento
Verificar desde la consola AWS que ambas instancias EC2 aparecen como **healthy** en el Target Group del ALB.

### Resultado Esperado
- Ambas instancias en estado `healthy`

### Resultado Obtenido
- ✅ web-1: healthy
- ✅ web-2: healthy

### Evidencia
Captura de pantalla: `capturas_servicios/alb-target-healthy.png`

---

## 6. Prueba de Alta Disponibilidad

### Procedimiento
1. Detener una instancia EC2 desde la consola AWS
2. Verificar que el ALB redirige el tráfico a la instancia restante
3. Verificar que el Auto Scaling Group lanza una nueva instancia

### Resultado Esperado
- Sitio web sigue accesible
- Nueva instancia se lanza automáticamente

### Resultado Obtenido
- ✅ Sitio accesible durante la falla
- ✅ ASG lanzó nueva instancia

### Evidencia
Captura de pantalla: `capturas_servicios/asg-replacement-instance.png`

---

## 7. Prueba de CloudWatch Alarmas

### Procedimiento
1. Ir a CloudWatch → Alarmas en la consola AWS
2. Verificar estado de las alarmas configuradas

### Resultado Esperado
- Alarmas en estado OK (o INSUFFICIENT_DATA)

### Resultado Obtenido
- ✅ Alarmas configuradas y funcionales

### Evidencia
Captura de pantalla: `capturas_servicios/cloudwatch-alarms-status.png`

## Resumen de Resultados

| # | Prueba | Estado | Fecha |
|---|--------|--------|-------|
| 1 | Login WordPress | ✅ Exitoso | Julio 2026 |
| 2 | Publicación de contenido | ✅ Exitoso | Julio 2026 |
| 3 | Conectividad RDS | ✅ Exitoso | Julio 2026 |
| 4 | S3 lectura/escritura | ✅ Exitoso | Julio 2026 |
| 5 | Health Check ALB | ✅ Exitoso | Julio 2026 |
| 6 | Alta disponibilidad | ✅ Exitoso | Julio 2026 |
| 7 | Alarmas CloudWatch | ✅ Configurado | Julio 2026 |
