import SwiftUI

struct CardView: View {
    let card: PlayingCard
    var isFaceDown = false

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(isFaceDown ? "?" : card.rank.label)
                    .font(.title2.weight(.black))
                Spacer()
                Image(systemName: isFaceDown ? "eye.slash.fill" : card.suit.symbol)
            }

            Spacer()

            Text(isFaceDown ? "Hidden" : card.suit.rawValue.uppercased())
                .font(.caption.weight(.bold))
                .lineLimit(1)

            Text(isFaceDown ? "The house watches." : "\(card.points) pts")
                .font(.caption2)
                .foregroundStyle(.secondary)
        }
        .padding(12)
        .frame(width: 96, height: 136)
        .background(cardBackground)
        .foregroundStyle(isFaceDown ? .white : .black)
        .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(.white.opacity(isFaceDown ? 0.25 : 0.45), lineWidth: 1)
        )
    }

    private var cardBackground: AnyShapeStyle {
        if isFaceDown {
            return AnyShapeStyle(LinearGradient(
                colors: [.indigo, .black],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ))
        }

        return AnyShapeStyle(LinearGradient(
            colors: [.white, Color(red: 0.98, green: 0.82, blue: 0.33)],
            startPoint: .top,
            endPoint: .bottom
        ))
    }
}
