import SwiftUI

struct ContentView: View {
    @State private var game = GameViewModel()

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.04, green: 0.05, blue: 0.08),
                    Color(red: 0.14, green: 0.05, blue: 0.18),
                    Color(red: 0.02, green: 0.12, blue: 0.12)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            if game.matchStarted {
                tableView
            } else {
                RelicPickerView(relics: Relic.allCases, chooseRelic: game.choose)
            }
        }
        .foregroundStyle(.white)
    }

    private var tableView: some View {
        VStack(spacing: 18) {
            header

            HStack(spacing: 10) {
                ForEach(game.opponentHand) { card in
                    CardView(card: card, isFaceDown: true)
                }
            }

            Spacer()

            VStack(spacing: 10) {
                if let trumpCard = game.trumpCard {
                    Text("Trump: \(trumpCard.suit.rawValue)")
                        .font(.headline)
                    CardView(card: trumpCard)
                        .scaleEffect(0.86)
                } else {
                    Text("Deck exhausted")
                        .font(.headline)
                }
            }

            Text(game.log)
                .font(.callout.weight(.semibold))
                .multilineTextAlignment(.center)
                .padding()
                .frame(maxWidth: .infinity)
                .background(.white.opacity(0.08))
                .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))

            HStack(spacing: 10) {
                ForEach(game.humanHand) { card in
                    Button {
                        game.playHumanCard(card)
                    } label: {
                        CardView(card: card)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .padding(20)
    }

    private var header: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 4) {
                Text("Briscas Rogue")
                    .font(.title.weight(.black))
                Text(game.selectedRelic?.name ?? "No relic")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 4) {
                Text("\(game.humanScore) - \(game.opponentScore)")
                    .font(.title2.weight(.black))
                Button("New Run") {
                    game.resetRun()
                }
                .font(.caption.weight(.bold))
            }
        }
    }
}

#Preview {
    ContentView()
}
