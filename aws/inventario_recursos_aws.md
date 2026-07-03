# Inventario de Recursos AWS

## 1. Amazon VPC

| Recurso | Nombre | Detalle |
|---------|--------|---------|
| VPC | comercial-nova-vpc | 10.0.0.0/16 |
| Subnet Pública 1 | comercial-nova-subnet-public-1a | 10.0.1.0/24 - us-east-1a |
| Subnet Pública 2 | comercial-nova-subnet-public-1b | 10.0.2.0/24 - us-east-1b |
| Subnet Privada 1 | comercial-nova-subnet-private-1a | 10.0.3.0/24 - us-east-1a |
| Subnet Privada 2 | comercial-nova-subnet-private-1b | 10.0.4.0/24 - us-east-1b |
| Internet Gateway | comercial-nova-igw | Adjunto a VPC |
| NAT Gateway | comercial-nova-nat-public-1a | Elastic IP asociada |
| S3 VPC Endpoint | comercial-nova-s3-endpoint | Gateway type |
| Route Table Pública | comercial-nova-rt-public | 0.0.0.0/0 → IGW |
| Route Table Privada | comercial-nova-rt-private | 0.0.0.0/0 → NAT, S3 → S3 Endpoint |

## 2. Amazon EC2

| Recurso | Nombre | Tipo | IP Privada | IP Pública | AZ | Estado |
|---------|--------|------|------------|------------|----|--------|
| Instancia 1 | comercial-nova-web-1 | t3.medium (estimado) | 10.0.1.10 | 98.92.148.154 | us-east-1a | Running |
| Instancia 2 | comercial-nova-web-2 | t3.medium (estimado) | 10.0.2.10 | 54.85.0.11 | us-east-1b | Running |
| Par de Claves | comercial-nova-key | RSA 2048 | — | — | — | Activo |
| Security Group | sg-ec2 | — | — | — | — | Activo |
| Security Group | sg-alb | — | — | — | — | Activo |
| Security Group | sg-rds | — | — | — | — | Activo |

## 3. Amazon S3

| Recurso | Nombre | Región | Versionado | Acceso Público |
|---------|--------|--------|------------|----------------|
| Bucket | comercial-nova-media | us-east-1 | Habilitado | Bloqueado |

## 4. Amazon RDS

| Recurso | Nombre | Tipo | Engine | Almacenamiento | Backups |
|---------|--------|------|--------|----------------|---------|
| Instancia DB | comercial-nova-db | db.t3.medium (estimado) | MySQL 8.0 | 20 GB gp2 | Automático (7 días retención) |

**Endpoint**: comercial-nova-db.cbmfksc9tota.us-east-1.rds.amazonaws.com
**Puerto**: 3306
**Usuario**: admin
**Base de datos**: wordpress

## 5. Elastic Load Balancing

| Recurso | Nombre | Tipo | DNS |
|---------|--------|------|-----|
| Load Balancer | comercial-nova-alb | Application | comercial-nova-alb-2127211148.us-east-1.elb.amazonaws.com |

## 6. Auto Scaling

| Recurso | Nombre | Mínimo | Máximo | Deseado | Política |
|---------|--------|--------|--------|---------|----------|
| Auto Scaling Group | comercial-nova-asg | 2 | 4 | 2 | Target CPU 70% |
| Launch Template | comercial-nova-launch-template | — | — | — | Ubuntu 22.04 + User Data |

## 7. CloudWatch

| Recurso | Nombre | Tipo |
|---------|--------|------|
| Dashboard | comercial-nova-dashboard | Dashboard personalizado |
| Alarma 1 | comercial-nova-alerta-cpu-ec2 | CPU EC2 > 70% |
| Alarma 2 | comercial-nova-alerta-cpu-rds | CPU RDS > 80% |

## 8. IAM

| Recurso | Nombre | Tipo |
|---------|--------|------|
| Role | LabRole | AWS Service Role |
| Instance Profile | LabInstanceProfile | EC2 |

## Resumen de Costos Estimados

| Servicio | Configuración | Costo Mensual Estimado |
|----------|---------------|----------------------|
| EC2 (2 x t3.medium) | 2 vCPU, 4 GB RAM c/u | ~$60 |
| RDS (db.t3.medium) | 2 vCPU, 4 GB RAM, 20 GB | ~$50 |
| ALB | Por hora + LCU | ~$20 |
| NAT Gateway | Por hora + datos | ~$35 |
| S3 | 5 GB Standard | ~$0.50 |
| **Total** | | **~$165.50** |

*Ver [estimación de costos](../costos/estimacion_costos.md) para más detalle.*
