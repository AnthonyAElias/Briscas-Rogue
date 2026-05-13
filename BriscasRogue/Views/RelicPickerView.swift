import SwiftUI

struct RelicPickerView: View {
    let relics: [Relic]
    let chooseRelic: (Relic) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Pick Your Omen")
                .font(.largeTitle.weight(.black))

            Text("A strange blessing for this run.")
                .foregroundStyle(.secondary)

            ForEach(relics) { relic in
                Button {
                    chooseRelic(relic)
                } label: {
                    HStack(spacing: 14) {
                        Image(systemName: icon(for: relic))
                            .font(.title2)
                            .frame(width: 36, height: 36)
                        VStack(alignment: .leading, spacing: 4) {
                            Text(relic.name)
                                .font(.headline)
                            Text(relic.description)
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                                .multilineTextAlignment(.leading)
                        }
                        Spacer()
                    }
                    .padding()
                    .background(.white.opacity(0.08))
                    .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                }
                .buttonStyle(.plain)
            }
        }
        .padding(24)
    }

    private func icon(for relic: Relic) -> String {
        switch relic {
        case .estampita: return "sparkles"
        case .neonCoqui: return "waveform.path.ecg"
        case .bodegaDebt: return "cart.fill"
        }
    }
}
