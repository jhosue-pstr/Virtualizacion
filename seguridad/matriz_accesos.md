# Matriz de Accesos y Seguridad

## Security Groups

### sg-alb (ALB Security Group)
| Regla | Tipo | Protocolo | Puerto | Origen | Descripción |
|-------|------|-----------|--------|--------|-------------|
| Inbound | HTTP | TCP | 80 | 0.0.0.0/0 | Tráfico web público |
| Outbound | HTTP | TCP | 80 | sg-ec2 | Tráfico hacia EC2 |

### sg-ec2 (EC2 Security Group)
| Regla | Tipo | Protocolo | Puerto | Origen | Descripción |
|-------|------|-----------|--------|--------|-------------|
| Inbound | HTTP | TCP | 80 | sg-alb | Tráfico del ALB |
| Inbound | SSH | TCP | 22 | IP específica | Acceso administrativo |
| Outbound | All | All | All | 0.0.0.0/0 | Salida a internet vía NAT |

### sg-rds (RDS Security Group)
| Regla | Tipo | Protocolo | Puerto | Origen | Descripción |
|-------|------|-----------|--------|--------|-------------|
| Inbound | MySQL | TCP | 3306 | sg-ec2 | Conexiones desde EC2 |
| Outbound | All | All | All | 0.0.0.0/0 | Tráfico de salida |

## IAM Roles y Políticas

### LabRole (Rol Único)
**Tipo**: AWS Service Role (EC2)

**Políticas adjuntas (AWS Academy predefinidas):**

| Política | Acciones Clave | Justificación |
|----------|----------------|---------------|
| AmazonS3FullAccess | s3:GetObject, s3:PutObject, s3:ListBucket | Acceso a bucket de medios de WordPress |
| AmazonRDSReadOnlyAccess | rds:Describe* | Monitoreo de instancia RDS |
| AmazonCloudWatchAgentAdmin | cloudwatch:PutMetricData | Envío de métricas personalizadas |
| AmazonEC2ReadOnlyAccess | ec2:Describe* | Monitoreo de instancias EC2 |

**Nota**: AWS Academy no permite la creación de roles IAM personalizados. Se utiliza el rol `LabRole` predefinido con políticas mínimas requeridas para el caso de estudio.

## Principio de Mínimo Privilegio

| Recurso | Acceso Concedido | Acceso Denegado |
|---------|------------------|-----------------|
| S3 Bucket (comercial-nova-media) | Lectura/Escritura desde EC2 | Acceso público, escritura desde internet |
| RDS MySQL | Conexiones desde EC2 (puerto 3306) | Acceso público, conexiones desde internet |
| EC2 SSH | Solo desde IP específica del administrador | Acceso desde cualquier IP |
| ALB HTTP | Desde cualquier origen (público) | — |
| WordPress Admin | Solo usuarios autenticados con rol admin | Acceso anónimo |

## Buenas Prácticas Implementadas

1. **Segmentación de red**: Subnets públicas vs privadas.
2. **Firewall por capas**: Security Groups específicos por servicio.
3. **Acceso SSH restringido**: Limitado a IP del administrador.
4. **Base de datos aislada**: RDS sin IP pública, solo accesible desde EC2.
5. **Buckets privados**: S3 sin acceso público, acceso solo via IAM.
6. **Claves de autenticación robustas**: Generadas por wp-cli.
7. **Puertos mínimos**: Solo puertos necesarios abiertos en cada SG.

## Recomendaciones Adicionales

- Implementar AWS WAF para protección contra SQL injection y XSS.
- Habilitar logs de acceso de S3 y RDS para auditoría.
- Configurar rotación de credenciales de base de datos.
- Implementar sesiones persistentes (sticky sessions) en ALB.
- Usar Systems Manager Session Manager en lugar de SSH cuando esté disponible.
