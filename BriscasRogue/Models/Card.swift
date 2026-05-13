import Foundation

enum Suit: String, CaseIterable, Identifiable {
    case oro = "Oro"
    case copa = "Copa"
    case espada = "Espada"
    case basto = "Basto"

    var id: String { rawValue }

    var symbol: String {
        switch self {
        case .oro: return "coin.fill"
        case .copa: return "wineglass.fill"
        case .espada: return "bolt.fill"
        case .basto: return "leaf.fill"
        }
    }

    var shortName: String {
        switch self {
        case .oro: return "O"
        case .copa: return "C"
        case .espada: return "E"
        case .basto: return "B"
        }
    }
}

enum Rank: Int, CaseIterable, Identifiable {
    case two = 2
    case three = 3
    case four = 4
    case five = 5
    case six = 6
    case seven = 7
    case sota = 10
    case caballo = 11
    case rey = 12
    case asCard = 1

    var id: Int { rawValue }

    var label: String {
        switch self {
        case .asCard: return "A"
        case .sota: return "S"
        case .caballo: return "C"
        case .rey: return "R"
        default: return String(rawValue)
        }
    }

    var points: Int {
        switch self {
        case .asCard: return 11
        case .three: return 10
        case .rey: return 4
        case .caballo: return 3
        case .sota: return 2
        default: return 0
        }
    }

    var strength: Int {
        switch self {
        case .asCard: return 10
        case .three: return 9
        case .rey: return 8
        case .caballo: return 7
        case .sota: return 6
        case .seven: return 5
        case .six: return 4
        case .five: return 3
        case .four: return 2
        case .two: return 1
        }
    }
}

struct PlayingCard: Identifiable, Equatable {
    let id = UUID()
    let suit: Suit
    let rank: Rank

    var points: Int { rank.points }
    var title: String { "\(rank.label) \(suit.shortName)" }
}
