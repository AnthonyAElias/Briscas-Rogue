import Foundation
import Observation

@Observable
final class GameViewModel {
    var humanHand: [PlayingCard] = []
    var opponentHand: [PlayingCard] = []
    var deck: [PlayingCard] = []
    var trumpCard: PlayingCard?
    var leadSide: PlayerSide = .human
    var humanScore = 0
    var opponentScore = 0
    var log = "Choose a relic, then step into the table."
    var selectedRelic: Relic?
    var matchStarted = false

    private var firstTrumpBonusAvailable = true

    func choose(_ relic: Relic) {
        selectedRelic = relic
        startMatch()
    }

    func startMatch() {
        var newDeck = BriscasRules.makeDeck().shuffled()
        trumpCard = newDeck.removeLast()
        deck = newDeck
        humanHand = drawCards(count: 3)
        opponentHand = drawCards(count: 3)
        humanScore = selectedRelic == .bodegaDebt ? -5 : 0
        opponentScore = 0
        leadSide = .human
        firstTrumpBonusAvailable = true
        matchStarted = true
        log = "Trump is \(trumpCard?.suit.rawValue ?? "unknown"). You lead the first trick."
    }

    func playHumanCard(_ card: PlayingCard) {
        guard matchStarted, let humanIndex = humanHand.firstIndex(of: card) else { return }
        let humanCard = humanHand.remove(at: humanIndex)

        if leadSide == .human {
            let opponentCard = chooseOpponentResponse(to: humanCard)
            resolve(leadCard: humanCard, followCard: opponentCard, lead: .human)
        } else {
            let opponentCard = opponentHand.removeFirst()
            resolve(leadCard: opponentCard, followCard: humanCard, lead: .opponent)
        }
    }

    func resetRun() {
        selectedRelic = nil
        matchStarted = false
        humanHand = []
        opponentHand = []
        deck = []
        trumpCard = nil
        humanScore = 0
        opponentScore = 0
        log = "Choose a relic, then step into the table."
    }

    private func chooseOpponentResponse(to humanCard: PlayingCard) -> PlayingCard {
        let trumpSuit = trumpCard?.suit
        let winningCards = opponentHand.filter { candidate in
            guard let trumpSuit else { return false }
            return BriscasRules.winner(
                leadCard: humanCard,
                followCard: candidate,
                leadSide: .human,
                trumpSuit: trumpSuit
            ).winner == .opponent
        }

        let chosen = winningCards.min(by: { $0.rank.strength < $1.rank.strength })
            ?? opponentHand.min(by: { $0.points < $1.points })
            ?? opponentHand[0]

        opponentHand.removeAll { $0 == chosen }
        return chosen
    }

    private func resolve(leadCard: PlayingCard, followCard: PlayingCard, lead: PlayerSide) {
        guard let trumpSuit = trumpCard?.suit else { return }
        var result = BriscasRules.winner(
            leadCard: leadCard,
            followCard: followCard,
            leadSide: lead,
            trumpSuit: trumpSuit
        )

        var bonus = bonusPoints(for: leadCard, and: followCard, winner: result.winner)
        result = TrickResult(winner: result.winner, points: result.points + bonus)

        if result.winner == .human {
            humanScore += result.points
        } else {
            opponentScore += result.points
        }

        leadSide = result.winner
        drawAfterTrick(winner: result.winner)

        let winnerName = result.winner == .human ? "You" : "The house"
        let bonusText = bonus > 0 ? " Bonus: +\(bonus)." : ""
        log = "\(winnerName) won \(result.points) points. \(leadCard.title) faced \(followCard.title).\(bonusText)"

        if humanHand.isEmpty && opponentHand.isEmpty {
            endMatch()
        }
    }

    private func bonusPoints(for first: PlayingCard, and second: PlayingCard, winner: PlayerSide) -> Int {
        guard winner == .human else { return 0 }
        var bonus = 0

        if selectedRelic == .estampita,
           firstTrumpBonusAvailable,
           [first.suit, second.suit].contains(trumpCard?.suit) {
            bonus += 3
            firstTrumpBonusAvailable = false
        }

        if selectedRelic == .neonCoqui,
           first.points == 0 || second.points == 0 {
            bonus += 2
        }

        if selectedRelic == .bodegaDebt {
            if first.rank == .rey { bonus += 3 }
            if second.rank == .rey { bonus += 3 }
        }

        return bonus
    }

    private func drawAfterTrick(winner: PlayerSide) {
        guard !deck.isEmpty else { return }

        if winner == .human {
            humanHand.append(drawOne())
            opponentHand.append(drawOne())
        } else {
            opponentHand.append(drawOne())
            humanHand.append(drawOne())
        }
    }

    private func drawCards(count: Int) -> [PlayingCard] {
        (0..<count).map { _ in drawOne() }
    }

    private func drawOne() -> PlayingCard {
        if deck.isEmpty, let trumpCard {
            self.trumpCard = nil
            return trumpCard
        }

        return deck.removeLast()
    }

    private func endMatch() {
        let result = humanScore > opponentScore ? "Run survives." : "Run collapses."
        log = "Final: \(humanScore)-\(opponentScore). \(result)"
    }
}
