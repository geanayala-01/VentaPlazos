import Foundation

/// Modelo de una venta a plazos. Hace todos los cálculos.
class VentaModel {
    static let tasaIGV = 0.18

    let nombre: String
    let precio: Double
    let cantidad: Int
    let meses: Int
    let tasaMensual: Double   // en porcentaje: 2 significa 2 %

    init(nombre: String, precio: Double, cantidad: Int, meses: Int, tasaMensual: Double) {
        self.nombre = nombre
        self.precio = precio
        self.cantidad = cantidad
        self.meses = meses
        self.tasaMensual = tasaMensual
    }

    var subtotal: Double { precio * Double(cantidad) }
    var igv: Double { subtotal * VentaModel.tasaIGV }
    var montoBase: Double { subtotal + igv }
    /// Interés simple: monto base × tasa mensual × meses.
    var interesesTotales: Double { montoBase * (tasaMensual / 100) * Double(meses) }
    var totalAPagar: Double { montoBase + interesesTotales }
    var cuotaMensual: Double { totalAPagar / Double(meses) }

    /// Formatea un número como soles, por ejemplo "S/ 2,360.00".
    static func soles(_ valor: Double) -> String {
        let formato = NumberFormatter()
        formato.numberStyle = .currency
        formato.locale = Locale(identifier: "es_PE")
        return formato.string(from: NSNumber(value: valor)) ?? String(format: "S/ %.2f", valor)
    }
}
