import Foundation

enum PlayerSide {
    case human
    case opponent
}

struct TrickResult {
    let winner: PlayerSide
    let points: Int
}

enum BriscasRules {
    static func makeDeck() -> [PlayingCard] {
        Suit.allCases.flatMap { suit in
            Rank.allCases.map { rank in
                PlayingCard(suit: suit, rank: rank)
            }
        }
    }

    static func winner(
        leadCard: PlayingCard,
        followCard: PlayingCard,
        leadSide: PlayerSide,
        trumpSuit: Suit
    ) -> TrickResult {
        let followSide: PlayerSide = leadSide == .human ? .opponent : .human
        let winningSide: PlayerSide

        if followCard.suit == leadCard.suit {
            winningSide = followCard.rank.strength > leadCard.rank.strength ? followSide : leadSide
        } else if followCard.suit == trumpSuit && leadCard.suit != trumpSuit {
            winningSide = followSide
        } else {
            winningSide = leadSide
        }

        return TrickResult(winner: winningSide, points: leadCard.points + followCard.points)
    }
}
