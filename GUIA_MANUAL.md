# Guía Manual - Lo que falta hacer

## 1. Diagrama de Arquitectura (draw.io)

1. Ir a **https://app.diagrams.net**
2. Elegir "Blank Diagram"
3. En la izquierda, buscar íconos de AWS (más formas → AWS)
4. Armar:
   ```
   Internet ←→ ALB ←→ [EC2 web-1 | EC2 web-2] ←→ RDS MySQL
                                              ←→ S3 Bucket
   EC2 → NAT Gateway → Internet (actualizaciones)
   EC2 → S3 VPC Endpoint → S3 (ruta privada)
   CloudWatch monitoreando EC2 + RDS + ALB
   ```
5. Marcar las 2 AZs (us-east-1a, us-east-1b)
6. File → Export as → PNG → guardar en `D:\Virtualizacion\arquitectura\diagrama.png`

## 2. CloudWatch Dashboard + Alarmas (Consola AWS)

### Dashboard
1. Consola AWS → CloudWatch → Dashboards → Create dashboard
2. Nombre: `comercial-nova-dashboard`
3. Add widget → "Line" → Metrics
4. Agregar:
   - **EC2**: AWS/EC2 → Per-Instance → CPUUtilization → seleccionar web-1 y web-2
   - **RDS**: AWS/RDS → DBInstance → CPUUtilization → comercial-nova-db
   - **ALB**: AWS/ApplicationELB → TargetGroup → RequestCount → seleccionar target group
5. Save dashboard
6. Tomar captura → guardar en `D:\Virtualizacion\monitoreo\dashboard_metricas.png`

### Alarma EC2
1. CloudWatch → Alarms → All alarms → Create alarm
2. Select metric → EC2 → Per-Instance → CPUUtilization
3. Seleccionar las 2 instancias
4. Condition: `> 70`, period: `5 min`, `2 of 3` datapoints
5. Alarm name: `comercial-nova-alerta-cpu-ec2`
6. Create alarm (sin SNS si no hay topic configurado)

### Alarma RDS
1. CloudWatch → Alarms → Create alarm
2. Select metric → RDS → DBInstance → CPUUtilization → comercial-nova-db
3. Condition: `> 80`, period: `5 min`, `2 of 3` datapoints
4. Alarm name: `comercial-nova-alerta-cpu-rds`

## 3. Capturas de Pantalla Necesarias

Para cada recurso en AWS Console, tomar captura y guardar en `D:\Virtualizacion\evidencias\capturas_servicios\`:

| # | Recurso | Nombre de archivo |
|---|---------|-------------------|
| 1 | VPC - Resumen | `vpc-overview.png` |
| 2 | VPC - Route Tables | `vpc-route-tables.png` |
| 3 | EC2 - Lista de instancias | `ec2-instances.png` |
| 4 | EC2 - Detalle de instancia (web-1) | `ec2-web1-detail.png` |
| 5 | EC2 - Security Groups | `ec2-security-groups.png` |
| 6 | S3 - Lista de buckets | `s3-bucket-list.png` |
| 7 | S3 - Detalle del bucket (versionado) | `s3-versioning.png` |
| 8 | S3 - Prueba de archivos | `s3-files.png` |
| 9 | RDS - Lista de instancias | `rds-instances.png` |
| 10 | RDS - Detalle (endpoint, backups) | `rds-detail.png` |
| 11 | ALB - Listener y target group | `alb-listener.png` |
| 12 | ALB - Target group healthy | `alb-target-healthy.png` |
| 13 | ASG - Detalle del grupo | `asg-detail.png` |
| 14 | CloudWatch - Dashboard | `cloudwatch-dashboard.png` |
| 15 | CloudWatch - Alarmas | `cloudwatch-alarms.png` |
| 16 | WordPress - Login exitoso | `wp-login-success.png` |
| 17 | WordPress - Dashboard | `wp-dashboard.png` |
| 18 | WordPress - Editor de post | `wp-post-editor.png` |
| 19 | WordPress - Post publicado (frontend) | `wp-post-frontend.png` |
| 20 | WordPress - Medios subidos | `wp-media-library.png` |

## 4. AWS Pricing Calculator

1. Ir a **https://calculator.aws**
2. Agregar estos servicios con valores estimados:
   - **EC2**: 2 x t3.medium, 30 GB EBS, us-east-1, Linux, 730 hrs/mes
   - **RDS**: db.t3.medium, MySQL, 20 GB, 730 hrs/mes
   - **NAT Gateway**: 1 NAT Gateway, 100 GB data processed
   - **ALB**: 1 ALB, 0.5 LCU promedio
   - **S3**: 5 GB Standard, 10k requests
   - **Data Transfer**: 50 GB salida
3. Exportar a PDF (opcional) o copiar resumen
4. Actualizar `D:\Virtualizacion\costos\estimacion_costos.md` con los valores exactos del calculador

## 5. Subir a GitHub

```bash
cd D:\Virtualizacion
git init
git add .
git commit -m "docs: entrega final - Comercial Nova WordPress en AWS"
git remote add origin https://github.com/TU_USUARIO/TU_REPO.git
git push -u origin main
```

## Resumen Final de Archivos

```
D:\Virtualizacion\
├── README.md
├── GUIA_MANUAL.md
├── CASO_ESTUDIO.md
├── comercial-nova-key.pem
├── arquitectura/
│   ├── diagrama.png (pendiente - hacer en draw.io)
│   └── justificacion_arquitectura.md
├── wordpress/
│   ├── instalacion_configuracion.md
│   └── evidencia_publicacion_contenido.md
├── infraestructura/
│   └── scripts/
│       └── user-data.sh
├── seguridad/
│   └── matriz_accesos.md
├── monitoreo/
│   ├── dashboard_metricas.png (pendiente - captura de CloudWatch)
│   └── alertas_configuradas.md
├── costos/
│   ├── estimacion_costos.md
│   └── optimizacion_costos.md
├── aws/
│   ├── inventario_recursos_aws.md
│   └── evidencias_ec2_s3_rds_cloudwatch.md
└── evidencias/
    ├── pruebas_funcionamiento.md
    └── capturas_servicios/
        └── (pendiente - 20 capturas de pantalla)
```
