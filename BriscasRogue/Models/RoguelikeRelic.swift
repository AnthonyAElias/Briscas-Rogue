import Foundation

enum Relic: String, CaseIterable, Identifiable {
    case estampita
    case neonCoqui
    case bodegaDebt

    var id: String { rawValue }

    var name: String {
        switch self {
        case .estampita: return "La Estampita"
        case .neonCoqui: return "Neon Coqui"
        case .bodegaDebt: return "Bodega Debt"
        }
    }

    var description: String {
        switch self {
        case .estampita: return "Your first trump card each match scores +3."
        case .neonCoqui: return "Win a trick with a zero-point card to gain +2."
        case .bodegaDebt: return "Start behind by 5, but all Rey cards score +3."
        }
    }
}
