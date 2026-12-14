import UIKit

/// Pantalla "Nueva Venta": lee los datos y los envía a "Resultado".
class NuevaVentaViewController: UIViewController {

    @IBOutlet weak var txtNombre: UITextField!
    @IBOutlet weak var txtPrecio: UITextField!
    @IBOutlet weak var txtCantidad: UITextField!
    @IBOutlet weak var txtMeses: UITextField!
    @IBOutlet weak var txtTasa: UITextField!

    override func viewDidLoad() {
        super.viewDidLoad()
        // Tocar fuera de los campos oculta el teclado.
        let toque = UITapGestureRecognizer(target: view, action: #selector(UIView.endEditing(_:)))
        toque.cancelsTouchesInView = false
        view.addGestureRecognizer(toque)
    }

    /// Convierte el texto de un campo en número (acepta coma o punto).
    private func numero(_ campo: UITextField) -> Double? {
        Double((campo.text ?? "").replacingOccurrences(of: ",", with: "."))
    }

    /// Crea el VentaModel con lo escrito, o nil si algún dato es inválido.
    private func leerVenta() -> VentaModel? {
        guard let nombre = txtNombre.text?.trimmingCharacters(in: .whitespaces), !nombre.isEmpty,
              let precio = numero(txtPrecio), precio > 0,
              let cantidad = Int(txtCantidad.text ?? ""), cantidad > 0,
              let meses = Int(txtMeses.text ?? ""), meses > 0,
              let tasa = numero(txtTasa), tasa >= 0
        else { return nil }

        return VentaModel(nombre: nombre, precio: precio, cantidad: cantidad,
                          meses: meses, tasaMensual: tasa)
    }

    // Antes de seguir el segue, valida los datos.
    override func shouldPerformSegue(withIdentifier identifier: String, sender: Any?) -> Bool {
        if identifier == "showResultado" && leerVenta() == nil {
            let alerta = UIAlertController(title: "Datos inválidos",
                                           message: "Completa todos los campos con valores mayores que cero.",
                                           preferredStyle: .alert)
            alerta.addAction(UIAlertAction(title: "OK", style: .default))
            present(alerta, animated: true)
            return false
        }
        return true
    }

    // Pasa el VentaModel a la pantalla siguiente.
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showResultado",
           let destino = segue.destination as? ResultadoViewController {
            destino.venta = leerVenta()
        }
    }
}
