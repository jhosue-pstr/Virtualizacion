# Estimación de Costos Mensuales

## Resumen

| Servicio | Costo Mensual Estimado (USD) | % del Total |
|----------|------------------------------|-------------|
| Amazon EC2 (2 instancias) | $60.00 | 36% |
| Amazon RDS | $50.00 | 30% |
| NAT Gateway | $35.00 | 21% |
| Application Load Balancer | $20.00 | 12% |
| Amazon S3 | $0.50 | 0% |
| **Total Estimado** | **~$165.50** | **100%** |

## Desglose por Servicio

### 1. Amazon EC2 (2 instancias t3.medium)

| Componente | Detalle | Costo |
|------------|---------|-------|
| 2 x t3.medium | 2 vCPU, 4 GB RAM, us-east-1 | $0.0416/h c/u = $59.90/mes |
| EBS gp2 | 2 x 30 GB | $6.00/mes |
| **Total EC2** | | **~$60.00/mes** |

### 2. Amazon RDS (MySQL)

| Componente | Detalle | Costo |
|------------|---------|-------|
| db.t3.medium | 2 vCPU, 4 GB RAM, MySQL | $0.068/h = $48.96/mes |
| Storage gp2 | 20 GB | $2.00/mes |
| Backups | Incluido (retención 7 días) | $0.00 |
| **Total RDS** | | **~$50.00/mes** |

### 3. NAT Gateway

| Componente | Detalle | Costo |
|------------|---------|-------|
| NAT Gateway por hora | us-east-1 | $0.045/h = $32.40/mes |
| Datos procesados | ~100 GB | $3.00/mes |
| **Total NAT** | | **~$35.00/mes** |

### 4. Application Load Balancer

| Componente | Detalle | Costo |
|------------|---------|-------|
| ALB por hora | us-east-1 | $0.0225/h = $16.20/mes |
| LCU (Load Balancer Capacity Units) | ~0.5 LCU promedio | $3.80/mes |
| **Total ALB** | | **~$20.00/mes** |

### 5. Amazon S3 (comercial-nova-media)

| Componente | Detalle | Costo |
|------------|---------|-------|
| Storage Standard | 5 GB | $0.12/mes |
| Requests (GET/PUT) | ~10,000 requests | $0.01/mes |
| Data Transfer | ~1 GB salida | $0.09/mes |
| **Total S3** | | **~$0.50/mes** |

### 6. Data Transfer (Salida a Internet)

| Componente | Detalle | Costo |
|------------|---------|-------|
| Desde ALB a internet | ~50 GB | $4.50/mes |
| **Total Data Transfer** | | **~$4.50/mes** |

## Notas sobre la Estimación

- Los precios están basados en la región **us-east-1 (N. Virginia)**.
- No se incluyen costos de AWS Academy (los labs tienen costos incluidos en la suscripción).
- Los costos reales pueden variar según el uso real de recursos.
- Se asume uso 24/7 (730 horas/mes).
- No se considera el descuento por Reserved Instances ni Savings Plans.
