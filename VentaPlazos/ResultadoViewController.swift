import UIKit

/// Pantalla "Resultado": muestra los cálculos del VentaModel recibido.
class ResultadoViewController: UIViewController {

    @IBOutlet weak var lblSubtotal: UILabel!
    @IBOutlet weak var lblIGV: UILabel!
    @IBOutlet weak var lblMontoBase: UILabel!
    @IBOutlet weak var lblIntereses: UILabel!
    @IBOutlet weak var lblTotal: UILabel!
    @IBOutlet weak var lblCuota: UILabel!

    var venta: VentaModel?

    override func viewDidLoad() {
        super.viewDidLoad()
        guard let v = venta else { return }
        title = v.nombre
        lblSubtotal.text = VentaModel.soles(v.subtotal)
        lblIGV.text = VentaModel.soles(v.igv)
        lblMontoBase.text = VentaModel.soles(v.montoBase)
        lblIntereses.text = VentaModel.soles(v.interesesTotales)
        lblTotal.text = VentaModel.soles(v.totalAPagar)
        lblCuota.text = VentaModel.soles(v.cuotaMensual)
    }
}
