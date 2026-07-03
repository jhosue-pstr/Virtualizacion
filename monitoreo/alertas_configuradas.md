# Alertas Configuradas en CloudWatch

## Alarma 1: CPU Alta en EC2

| Parámetro | Valor |
|-----------|-------|
| **Nombre** | comercial-nova-alerta-cpu-ec2 |
| **Métrica** | AWS/EC2 → CPUUtilization |
| **Estadística** | Promedio |
| **Período** | 5 minutos |
| **Umbral** | > 70% |
| **Evaluación** | 2 de 3 períodos consecutivos |
| **Acción** | Auto Scaling (política de escalado) |
| **Estado** | Configurada |

### Comportamiento
- **OK**: CPU ≤ 70% → Sin acción
- **ALARM**: CPU > 70% por 10+ minutos → Dispara escalado horizontal (agrega instancias EC2)
- **INSUFFICIENT_DATA**: Sin datos suficientes

### Propósito
Detectar picos de carga en las instancias EC2 que ejecutan WordPress y escalar automáticamente para mantener el rendimiento.

## Alarma 2: CPU Alta en RDS

| Parámetro | Valor |
|-----------|-------|
| **Nombre** | comercial-nova-alerta-cpu-rds |
| **Métrica** | AWS/RDS → CPUUtilization (DBInstanceIdentifier = comercial-nova-db) |
| **Estadística** | Promedio |
| **Período** | 5 minutos |
| **Umbral** | > 80% |
| **Evaluación** | 2 de 3 períodos consecutivos |
| **Acción** | Notificación (SNS topic) |
| **Estado** | Configurada |

### Comportamiento
- **OK**: CPU ≤ 80% → Sin acción
- **ALARM**: CPU > 80% por 10+ minutos → Alerta al administrador
- **INSUFFICIENT_DATA**: Sin datos suficientes

### Propósito
Detectar sobrecarga en la base de datos que podría afectar el rendimiento de WordPress, permitiendo al administrador considerar un upgrade de instancia o optimización de consultas.

## Visualización en Dashboard

Ambas alarmas se visualizan en el dashboard `comercial-nova-dashboard` junto con las métricas en tiempo real de EC2, RDS y ALB.

### Widgets del Dashboard

1. **EC2 CPU Utilization**: Línea con CPU de cada instancia EC2
2. **RDS CPU + DB Connections**: CPU de RDS con conteo de conexiones
3. **ALB Request Count**: Requests totales al ALB
4. **Estado de Alarmas**: Indicadores de estado OK/ALARM

## Notas

- Las alarmas utilizan métricas estándar de CloudWatch (sin agente CloudWatch adicional).
- El período de 5 minutos es el mínimo para métricas estándar de EC2 sin agente CloudWatch.
- Para métricas más granulares (< 1 minuto), se requiere instalar el agente CloudWatch en las EC2.
