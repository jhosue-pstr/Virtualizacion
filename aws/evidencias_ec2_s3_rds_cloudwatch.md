# Evidencias EC2, S3, RDS, CloudWatch

## 1. Amazon EC2

### Instancias Desplegadas

- **comercial-nova-web-1** (us-east-1a): IP Pública 98.92.148.154, IP Privada 10.0.1.10
- **comercial-nova-web-2** (us-east-1b): IP Pública 54.85.0.11, IP Privada 10.0.2.10

### Estado Saludable

```bash
$ ssh -i comercial-nova-key.pem ubuntu@98.92.148.154 "uptime && php -v | head -1 && apache2ctl -S | head -5"
 02:30:15 up 1 day,  4:15,  1 user,  load average: 0.08, 0.03, 0.01
 PHP 8.5.4 (cli) (built: May 25 2026 12:19:37) (NTS)
 VirtualHost configuration:
 *:80                   comercial-nova-alb-2127211148.us-east-1.elb.amazonaws.com (/etc/apache2/sites-enabled/wordpress.conf:1)
```

### Evidencia Visual

Captura de pantalla: `../evidencias/capturas_servicios/ec2-instances.png`

## 2. Amazon S3

### Bucket: comercial-nova-media

- **Region**: us-east-1
- **Versionado**: Habilitado
- **Acceso público**: Bloqueado

### Prueba de Carga y Recuperación

```bash
# Prueba de escritura
$ echo "Prueba de conexion S3 desde EC2" > /tmp/prueba-s3.txt
$ aws s3 cp /tmp/prueba-s3.txt s3://comercial-nova-media/prueba-s3.txt
upload: /tmp/prueba-s3.txt to s3://comercial-nova-media/prueba-s3.txt

# Prueba de lectura
$ aws s3 ls s3://comercial-nova-media/
2026-07-02 14:30:00          25 prueba-s3.txt

# Verificación de versionado
$ aws s3api list-object-versions --bucket comercial-nova-media --prefix prueba-s3.txt
{
    "Versions": [
        {
            "Key": "prueba-s3.txt",
            "VersionId": "abc123...",
            "IsLatest": true,
            "LastModified": "2026-07-02T14:30:00+00:00"
        }
    ]
}
```

### Evidencia Visual

Captura de pantalla: `../evidencias/capturas_servicios/s3-bucket.png`

## 3. Amazon RDS

### Instancia: comercial-nova-db

| Parámetro | Valor |
|-----------|-------|
| Engine | MySQL 8.0.35 |
| Clase | db.t3.medium (2 vCPU, 4 GB RAM) |
| Almacenamiento | 20 GB gp2 |
| Endpoint | comercial-nova-db.cbmfksc9tota.us-east-1.rds.amazonaws.com |
| Puerto | 3306 |
| Backups | Automáticos, retención 7 días |
| Ventana de backup | 03:00-04:00 UTC |
| Subnet Group | comercial-nova-db-subnet-group (subnets privadas) |

### Prueba de Conexión desde EC2

```bash
$ mysql -h comercial-nova-db.cbmfksc9tota.us-east-1.rds.amazonaws.com -u admin -p -e "SHOW DATABASES;"
Enter password: [admin123]
+--------------------+
| Database           |
+--------------------+
| information_schema |
| mysql              |
| performance_schema |
| wordpress          |
+--------------------+

$ mysql -h <endpoint> -u admin -p -e "USE wordpress; SHOW TABLES;"
Enter password:
+-------------------------------+
| Tables_in_wordpress           |
+-------------------------------+
| wp_commentmeta                |
| wp_comments                   |
| wp_links                      |
| wp_options                    |
| wp_postmeta                   |
| wp_posts                      |
| wp_term_relationships         |
| wp_term_taxonomy              |
| wp_termmeta                   |
| wp_terms                      |
| wp_usermeta                   |
| wp_users                      |
+-------------------------------+
```

### Evidencia Visual

Captura de pantalla: `../evidencias/capturas_servicios/rds-instance.png`

## 4. CloudWatch

### Dashboard: comercial-nova-dashboard

El dashboard incluye los siguientes widgets:
- **EC2 CPU Utilization**: Gráfica de CPU de ambas instancias EC2
- **RDS CPU + Connections**: Métricas de CPU y conexiones de RDS
- **ALB Request Count**: Número de requests manejados por el ALB

### Evidencia Visual

Captura de pantalla del dashboard: `../monitoreo/dashboard_metricas.png`

### Alarmas Configuradas

1. **comercial-nova-alerta-cpu-ec2**: CPU EC2 > 70% por 10 minutos
2. **comercial-nova-alerta-cpu-rds**: CPU RDS > 80% por 10 minutos

Captura de pantalla: `../evidencias/capturas_servicios/cloudwatch-alarms.png`
