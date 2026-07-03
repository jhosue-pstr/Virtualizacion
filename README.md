# Comercial Nova - WordPress en AWS

## Integrantes

- **Ronald Kevin Galvez Vicente** — Responsable de infraestructura y despliegue

## Problema Planteado

Comercial Nova requiere migrar su sitio web WordPress a una infraestructura escalable y altamente disponible en AWS, eliminando los problemas de rendimiento y disponibilidad que presentaba su hosting compartido actual. La solución debe soportar picos de tráfico sin degradación, garantizar la persistencia de datos, y optimizar costos operativos.

### Alcance

- Diseñar e implementar una arquitectura de 3 capas (presentación, aplicación, datos) en AWS.
- Desplegar WordPress con alta disponibilidad usando múltiples zonas de disponibilidad.
- Configurar balanceo de carga y auto scaling para manejar variaciones de tráfico.
- Almacenar medios de WordPress en Amazon S3 para escalabilidad y durabilidad.
- Implementar monitoreo y alarmas para garantizar la operación continua.
- Documentar la arquitectura, costos estimados y procedimientos de seguridad.

## Arquitectura Propuesta

![Diagrama de Arquitectura](arquitectura/diagrama.png)

La solución sigue una arquitectura de 3 capas desplegada en 2 zonas de disponibilidad:

1. **Capa de Presentación**: Application Load Balancer (ALB) distribuye el tráfico entre instancias EC2 en diferentes AZs.
2. **Capa de Aplicación**: Instancias EC2 con Apache + PHP 8.5 ejecutando WordPress, protegidas por Auto Scaling Group.
3. **Capa de Datos**: Amazon RDS MySQL para la base de datos y Amazon S3 para almacenamiento de medios.

### Flujo de Tráfico

```
Usuario → ALB (comercial-nova-alb) → EC2 (Apache + PHP + WordPress) → RDS (MySQL)
                                                                     → S3 (Medios)
```

## Servicios Cloud Utilizados

| Servicio | Propósito | Justificación |
|----------|-----------|---------------|
| Amazon VPC | Red aislada y segmentada | Control total de la red, subnets públicas/privadas, NAT para salida a internet |
| Amazon EC2 | Servidores de aplicación | Flexibilidad de configuración, control del stack web (Apache + PHP 8.5) |
| Amazon RDS | Base de datos MySQL | Gestión automatizada de backups, parches, réplicas; alta disponibilidad |
| Amazon S3 | Almacenamiento de medios | Escalabilidad ilimitada, durabilidad 99.999999999%, versionado |
| ALB | Balanceo de carga | Distribución de tráfico cross-AZ, health checks, SSL termination |
| Auto Scaling | Escalado automático | Ajuste de capacidad basado en CPU, resiliencia ante fallos de AZ |
| NAT Gateway | Salida a internet para recursos privados | Necesario para que EC2 privadas descarguen actualizaciones y plugins |
| CloudWatch | Monitoreo y alarmas | Visibilidad de métricas clave, alertas proactivas |
| IAM | Seguridad y permisos | Principio de mínimo privilegio, roles para EC2 y servicios |

## Pasos para Desplegar

### Prerrequisitos
- Cuenta AWS Academy con acceso a la región us-east-1
- AWS CLI configurado o acceso a la consola web
- Clave SSH generada para acceso a instancias EC2

### Resumen de Despliegue

1. **VPC**: Crear VPC 10.0.0.0/16 con 2 subnets públicas y 2 privadas en 2 AZs.
2. **Gateway**: Configurar Internet Gateway, NAT Gateway y S3 VPC Endpoint.
3. **RDS**: Crear instancia MySQL en subnets privadas con backups automáticos.
4. **S3**: Crear bucket con versionado habilitado y políticas de acceso restringido.
5. **EC2**: Lanzar instancias con Ubuntu 22.04 + User Data para instalar Apache, PHP 8.5, WordPress y wp-cli.
6. **ALB**: Configurar Application Load Balancer con Target Group apuntando a las EC2.
7. **ASG**: Crear Auto Scaling Group con política de escalado por CPU al 70%.
8. **CloudWatch**: Configurar dashboard con métricas de EC2, RDS y ALB; crear alarmas de CPU.

## Acceso al WordPress

**URL del sitio:** http://comercial-nova-alb-2127211148.us-east-1.elb.amazonaws.com

**URL del panel admin:** http://comercial-nova-alb-2127211148.us-east-1.elb.amazonaws.com/wp-admin

**Credenciales:**
- Usuario: `admin`
- Contraseña: `Admin12345`

## Evidencias de Funcionamiento

- Login exitoso en WordPress y acceso al dashboard.
- Publicación de contenido con imágenes almacenadas en S3.
- Health checks del ALB mostrando instancias saludables.
- Métricas de EC2, RDS y ALB en CloudWatch Dashboard.
- Alarma de CPU configurada y funcional.
- Pruebas de carga/descarga en S3 desde EC2.

## Estrategia de Seguridad

- **Red**: VPC aislada, subnets públicas solo para ALB y NAT, subnets privadas para EC2 y RDS.
- **Firewall**: Security Groups con puertos mínimos (80/443 para ALB, 3306 para RDS desde EC2, 22 para SSH desde IP específica).
- **IAM**: Rol LabRole con permisos mínimos para EC2 (acceso a S3), RDS y CloudWatch.
- **Base de Datos**: RDS en subnets privadas, sin acceso público, credenciales rotadas.
- **WordPress**: Claves de autenticación únicas, tabla wp_ con prefijo personalizado.

## Monitoreo

- **Dashboard CloudWatch**: Métricas de CPU de EC2, RDS Database Connections, ALB Request Count.
- **Alarmas**: 
  - CPU EC2 > 70% por 10 minutos → notificación y escalado.
  - CPU RDS > 80% por 10 minutos → alerta de sobrecarga.

## Estimación de Costos

Ver [estimación de costos](costos/estimacion_costos.md) y [optimización de costos](costos/optimizacion_costos.md).

## Evidencias Específicas AWS

Las evidencias detalladas se encuentran en:
- [Inventario de Recursos AWS](aws/inventario_recursos_aws.md)
- [Evidencias EC2, S3, RDS, CloudWatch](aws/evidencias_ec2_s3_rds_cloudwatch.md)

## Limitaciones Conocidas y Mejoras Futuras

### Limitaciones
- AWS Academy no permite crear roles IAM personalizados (se usó LabRole predefinido).
- No se pudo habilitar SSL/TLS por falta de ACM en AWS Academy.
- El Auto Scaling Group crea instancias adicionales que requieren configuración manual de WordPress.
- Sin sesiones persistentes (sticky sessions) en el ALB, el login requiere claves de autenticación sincronizadas.

### Mejoras Futuras
- Implementar CI/CD con CodeDeploy para despliegues automatizados de WordPress.
- Migrar a contenedores (ECS/EKS) para mejor portabilidad y escalabilidad.
- Implementar CloudFront CDN para distribución global de contenido estático.
- Configurar AWS WAF para protección contra ataques web comunes.
- Automatizar la infraestructura con Terraform o CloudFormation.
- Implementar backups automáticos de la base de datos a S3.
- Habilitar sesiones persistentes (sticky sessions) con cookies de aplicación.
