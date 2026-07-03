# Optimización de Costos

## Componentes de Mayor Costo

| Componente | Costo Mensual | % | Estrategia de Optimización |
|------------|---------------|---|---------------------------|
| EC2 | $60.00 | 36% | Rightsizing, apagado programado |
| RDS | $50.00 | 30% | Rightsizing, Reserved Instance |
| NAT Gateway | $35.00 | 21% | Reducir tráfico, alternativas |
| ALB | $20.00 | 12% | Optimizar LCUs |

## Estrategias de Optimización

### 1. Rightsizing EC2

**Problema**: t3.medium (2 vCPU, 4 GB RAM) puede ser excesivo para WordPress con tráfico moderado.

**Solución**: Evaluar si t3.small (2 vCPU, 2 GB RAM) es suficiente para la carga actual.

| Instancia | vCPU | RAM | Costo/h | Ahorro/mes |
|-----------|------|-----|---------|------------|
| t3.medium (actual) | 2 | 4 GB | $0.0416 | — |
| t3.small | 2 | 2 GB | $0.0208 | ~$30.00 (50%) |
| t3.micro | 2 | 1 GB | $0.0104 | ~$45.00 (75%) |

**Recomendación**: Usar t3.small y monitorear si la CPU se mantiene bajo 70%.

### 2. Apagado Programado de EC2

**Problema**: Las instancias EC2 funcionan 24/7.

**Solución**: Apagar instancias fuera del horario laboral si el sitio no requiere disponibilidad 24/7.

| Escenario | Horas activas/mes | Costo/mes | Ahorro |
|-----------|-------------------|-----------|--------|
| 24/7 (actual) | 730 | $60.00 | — |
| 12x5 (lun-vie 7am-7pm) | ~260 | $21.36 | ~$38.64 (64%) |
| 16x6 (lun-sab 6am-10pm) | ~416 | $34.18 | ~$25.82 (43%) |

**Nota**: Requiere detener el Auto Scaling Group fuera del horario.

### 3. Amazon RDS Reserved Instance

**Problema**: RDS bajo demanda es costoso a largo plazo.

**Solución**: Comprar Reserved Instance de 1 año.

| Tipo | Costo/mes | Ahorro |
|------|-----------|--------|
| Bajo demanda (actual) | $50.00 | — |
| RI 1 año - parcial por adelantado | ~$34.00 | ~$16.00 (32%) |
| RI 3 años - parcial por adelantado | ~$25.00 | ~$25.00 (50%) |

### 4. Optimización NAT Gateway

**Problema**: NAT Gateway cuesta $0.045/h incluso cuando no hay tráfico.

**Solución**: 
- Reducir tráfico saliente usando S3 VPC Endpoint (ya implementado).
- Considerar instancia NAT (t3.nano) como alternativa de bajo costo (~$5/mes).

**Advertencia**: La instancia NAT no es administrada y requiere configuración manual de alta disponibilidad.

### 5. Optimización S3

| Estrategia | Ahorro Estimado |
|------------|-----------------|
| Transición de objetos > 30 días a S3 Standard IA | ~40% en costos de storage |
| Transición de objetos > 90 días a S3 Glacier Deep Archive | ~80% en costos de storage |
| Configurar ciclo de vida automático | Sin costo adicional |

**Solución**: Implementar política de ciclo de vida en S3:
```json
{
    "Rules": [
        {
            "Id": "MediaLifecycle",
            "Status": "Enabled",
            "Transitions": [
                {"Days": 30, "StorageClass": "STANDARD_IA"},
                {"Days": 90, "StorageClass": "GLACIER_DEEP_ARCHIVE"}
            ]
        }
    ]
}
```

### 6. Optimización ALB

**Problema**: ALB tiene costo base fijo independientemente del tráfico.

**Solución**: 
- Consolidar múltiples ALBs (si aplica).
- Monitorear LCUs para verificar que la capacidad no esté sobredimensionada.

## Resumen de Ahorro Potencial

| Estrategia | Ahorro/mes | Costo Original | Costo Optimizado |
|------------|-----------|----------------|------------------|
| Rightsizing EC2 a t3.small | $30.00 | $165.50 | $135.50 |
| + Apagado programado (12x5) | +$8.64 | $135.50 | $126.86 |
| + RI RDS 1 año | +$16.00 | $126.86 | $110.86 |
| **Ahorro total** | **~$54.64 (33%)** | — | — |

## Recomendaciones Finales

1. **Corto plazo**: Rightsizing EC2 a t3.small + política de ciclo de vida S3.
2. **Mediano plazo**: Reserved Instance para RDS + apagado programado.
3. **Largo plazo**: Evaluar migración a contenedores (ECS Fargate) para eliminar sobrecostos de infraestructura EC2.
