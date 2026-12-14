import UIKit

/// Paleta y estilos visuales de la app (solo diseño, sin lógica).
enum Estilo {
    static let azul       = UIColor(red: 0.039, green: 0.180, blue: 0.431, alpha: 1) // #0A2E6E
    static let naranja    = UIColor(red: 0.949, green: 0.420, blue: 0.114, alpha: 1) // #F26B1D
    static let fondo      = UIColor(red: 0.961, green: 0.969, blue: 0.980, alpha: 1) // #F5F7FA
    static let campo      = UIColor(red: 0.973, green: 0.976, blue: 0.984, alpha: 1) // #F8F9FB
    static let borde      = UIColor(red: 0.890, green: 0.910, blue: 0.937, alpha: 1) // #E3E8EF
    static let texto      = UIColor(red: 0.110, green: 0.137, blue: 0.200, alpha: 1) // #1C2333
    static let textoSuave = UIColor(red: 0.420, green: 0.447, blue: 0.502, alpha: 1) // #6B7280

    /// Barra superior azul con título blanco.
    static func configurarBarraNavegacion() {
        let apariencia = UINavigationBarAppearance()
        apariencia.configureWithOpaqueBackground()
        apariencia.backgroundColor = azul
        apariencia.shadowColor = .clear
        apariencia.titleTextAttributes = [
            .foregroundColor: UIColor.white,
            .font: UIFont.systemFont(ofSize: 17, weight: .semibold)
        ]
        let barra = UINavigationBar.appearance()
        barra.standardAppearance = apariencia
        barra.scrollEdgeAppearance = apariencia
        barra.compactAppearance = apariencia
        barra.tintColor = .white
    }
}

/// Navegación con barra azul: hora/batería y flecha "atrás" en blanco.
class NavegacionController: UINavigationController {
    override var preferredStatusBarStyle: UIStatusBarStyle { .lightContent }
    override var childForStatusBarStyle: UIViewController? { nil }

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationBar.tintColor = .white
        navigationBar.overrideUserInterfaceStyle = .dark
    }
}

/// Tarjeta con esquinas redondeadas y sombra suave.
/// Si `destacada` es true, se pinta azul (para la cuota).
class TarjetaView: UIView {
    @IBInspectable var destacada: Bool = false { didSet { aplicarEstilo() } }

    override init(frame: CGRect) { super.init(frame: frame); aplicarEstilo() }
    required init?(coder: NSCoder) { super.init(coder: coder); aplicarEstilo() }

    private func aplicarEstilo() {
        backgroundColor = destacada ? Estilo.azul : .white
        layer.cornerRadius = 20
        layer.cornerCurve = .continuous
        layer.shadowColor = Estilo.azul.cgColor
        layer.shadowOpacity = destacada ? 0.25 : 0.08
        layer.shadowRadius = 18
        layer.shadowOffset = CGSize(width: 0, height: 8)
    }
}

/// Campo de texto con fondo claro, borde fino y margen interno.
class CampoTextField: UITextField {
    private let relleno = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)

    override init(frame: CGRect) { super.init(frame: frame); aplicarEstilo() }
    required init?(coder: NSCoder) { super.init(coder: coder); aplicarEstilo() }

    private func aplicarEstilo() {
        borderStyle = .none
        backgroundColor = Estilo.campo
        layer.cornerRadius = 12
        layer.cornerCurve = .continuous
        layer.borderWidth = 1
        layer.borderColor = Estilo.borde.cgColor
        font = .systemFont(ofSize: 17, weight: .medium)
        textColor = Estilo.texto
        tintColor = Estilo.azul
        if let texto = placeholder {
            attributedPlaceholder = NSAttributedString(
                string: texto,
                attributes: [.foregroundColor: Estilo.textoSuave.withAlphaComponent(0.6)])
        }
    }

    override func textRect(forBounds bounds: CGRect) -> CGRect { bounds.inset(by: relleno) }
    override func editingRect(forBounds bounds: CGRect) -> CGRect { bounds.inset(by: relleno) }
    override func placeholderRect(forBounds bounds: CGRect) -> CGRect { bounds.inset(by: relleno) }

    // El borde se pone azul mientras el campo está activo.
    override func becomeFirstResponder() -> Bool {
        let activo = super.becomeFirstResponder()
        if activo { layer.borderColor = Estilo.azul.cgColor; layer.borderWidth = 1.5 }
        return activo
    }

    override func resignFirstResponder() -> Bool {
        let listo = super.resignFirstResponder()
        layer.borderColor = Estilo.borde.cgColor
        layer.borderWidth = 1
        return listo
    }
}

/// Botón principal naranja.
class BotonPrincipal: UIButton {
    override init(frame: CGRect) { super.init(frame: frame); aplicarEstilo() }
    required init?(coder: NSCoder) { super.init(coder: coder); aplicarEstilo() }

    private func aplicarEstilo() {
        var config = UIButton.Configuration.filled()
        config.title = configuration?.title ?? title(for: .normal)
        config.baseBackgroundColor = Estilo.naranja
        config.baseForegroundColor = .white
        config.cornerStyle = .large
        config.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { atributos in
            var nuevos = atributos
            nuevos.font = .systemFont(ofSize: 17, weight: .bold)
            return nuevos
        }
        configuration = config
        layer.shadowColor = Estilo.naranja.cgColor
        layer.shadowOpacity = 0.3
        layer.shadowRadius = 12
        layer.shadowOffset = CGSize(width: 0, height: 6)
    }
}
