# Justificación de la Arquitectura

## Modelo de 3 Capas

Se optó por una arquitectura de 3 capas para separar claramente las responsabilidades y permitir la escalabilidad independiente de cada componente:

### 1. Capa de Presentación (ALB)
- **Application Load Balancer** distribuye el tráfico HTTP entre las instancias EC2 en diferentes zonas de disponibilidad.
- Realiza health checks periódicos para asegurar que solo las instancias saludables reciban tráfico.
- Actúa como punto único de entrada, simplificando la gestión de DNS y certificados SSL.

### 2. Capa de Aplicación (EC2 + WordPress)
- **Múltiples AZs**: Las instancias EC2 se distribuyen en 2 zonas de disponibilidad (us-east-1a, us-east-1b) para garantizar alta disponibilidad.
- **Auto Scaling Group**: Escalado horizontal basado en CPU al 70% para manejar picos de tráfico sin intervención manual.
- **Stack Web**: Apache 2.4.66 + PHP 8.5.4 + WordPress 7.0, instalado mediante User Data para consistencia.

### 3. Capa de Datos (RDS + S3)
- **Amazon RDS MySQL**: Base de datos administrada con backups automáticos, parches automáticos y alta disponibilidad.
- **Amazon S3**: Almacenamiento de medios (imágenes, videos, documentos) con durabilidad del 99.999999999% y versionado.

## Topología de Red

### VPC (10.0.0.0/16)
- **Subnets Públicas** (10.0.1.0/24, 10.0.2.0/24): ALB y NAT Gateway.
- **Subnets Privadas** (10.0.3.0/24, 10.0.4.0/24): EC2 y RDS.
- **Internet Gateway**: Permite tráfico de entrada/salida a internet para recursos públicos.
- **NAT Gateway**: Permite que las instancias EC2 en subnets privadas accedan a internet (actualizaciones, plugins de WordPress) sin exponerlas directamente.
- **S3 VPC Endpoint**: Conexión privada a S3 sin pasar por internet, reduciendo costos y mejorando seguridad.

### Justificación de NAT Gateway
Las instancias EC2 en subnets privadas necesitan acceso a internet para:
1. Descargar actualizaciones de seguridad del sistema operativo.
2. Instalar y actualizar plugins/temas de WordPress.
3. Acceder a repositorios de paquetes (apt).

Sin NAT Gateway, estas instancias no tendrían salida a internet. Se eligió NAT Gateway sobre una instancia NAT por su administración gestionada, alta disponibilidad y escalabilidad automática.

## Seguridad por Capas

1. **Red**: VPC aislada con subnets segmentadas.
2. **Firewall**: Security Groups con reglas de mínimo privilegio.
3. **IAM**: Roles con permisos mínimos necesarios.
4. **Base de Datos**: RDS en subnets privadas sin acceso público.
5. **WordPress**: Claves de autenticación únicas, prefijo de tabla configurable.

## Elección de Tecnologías

| Componente | Tecnología | Alternativa | Razón |
|------------|------------|-------------|-------|
| Servidor Web | Apache 2.4 | Nginx | Compatibilidad nativa con WordPress, .htaccess |
| PHP | PHP 8.5 | PHP 8.4/8.3 | Última versión estable, mejor rendimiento y seguridad |
| Base de Datos | RDS MySQL | MariaDB en EC2 | Gestión administrada, backups automáticos, alta disponibilidad |
| Almacenamiento | S3 | EFS | Escalabilidad ilimitada, costo menor para archivos estáticos |
| Balanceo | ALB | NLB/CLB | Capa 7, routing por path, health checks HTTP |
| Escalado | ASG | Manual | Automatización, resiliencia, optimización de costos |

## Diagrama de Flujo de Datos

```
Internet
    │
    ▼
┌─────────────┐     ┌─────────────┐
│   ALB       │────▶│ EC2 Web-1   │──▶ RDS MySQL
│ (Pública)   │     │ (Privada)   │──▶ S3 Bucket
└─────────────┘     └─────────────┘
    │
    ▼
┌─────────────┐     ┌─────────────┐
│   ALB       │────▶│ EC2 Web-2   │──▶ RDS MySQL
│ (Pública)   │     │ (Privada)   │──▶ S3 Bucket
└─────────────┘     └─────────────┘
                           │
                           ▼
                    ┌──────────────┐
                    │ NAT Gateway  │──▶ Internet (actualizaciones)
                    └──────────────┘
```
