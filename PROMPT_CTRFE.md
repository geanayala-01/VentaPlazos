# Prompt usado (estructura CTRFE)

**C – Contexto:** App iOS en Swift con UIKit y Storyboard ("VentaPlazos"). Tiene dos pantallas, "Nueva Venta" y "Resultado", unidas por un segue Show con identifier `showResultado`. Los datos pasan hacia adelante con `prepare(for:sender:)` usando la clase `VentaModel`.

**T – Tarea:** Implementar `VentaModel` y los dos ViewControllers para calcular una venta a plazos de un electrodoméstico, y mejorar el diseño visual para que se vea como una app de banca móvil, elegante y sin cansar la vista.

**R – Restricciones:**
- `VentaModel` debe ser `class`.
- Usar exactamente estas fórmulas:
  - subtotal = precioUnitario × cantidad
  - igv = subtotal × 0.18
  - base = subtotal + igv
  - intereses = base × (tasaInteresMensual / 100) × meses
  - total = base + intereses
  - cuota = total / meses
- Validar que no haya campos vacíos ni valores en cero.
- El cambio de diseño no debe tocar la lógica, los outlets ni el segue.
- Sin librerías externas.

**F – Formato:** Archivos Swift separados (modelo, controladores y estilos), Storyboard con Auto Layout y montos formateados en soles (S/).

**E – Ejemplo:** precio 1000, cantidad 2, 12 meses, tasa 2 % →
subtotal S/ 2,000.00 · IGV S/ 360.00 · base S/ 2,360.00 · intereses S/ 566.40 · total S/ 2,926.40 · cuota S/ 243.87
