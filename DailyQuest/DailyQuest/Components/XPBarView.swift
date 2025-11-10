// XPBarView.swift
// DailyQuest

import SwiftUI

struct XPBarView: View {
    var currentXP: Int
    var maxXP: Int

    private var progress: Double { max(0, min(1, Double(currentXP) / Double(maxXP))) }

    var body: some View {
        ZStack {
            Capsule().fill(Color.purple.opacity(0.15))
            GeometryReader { geo in
                Capsule()
                    .fill(Color.green)
                    .frame(width: geo.size.width * progress)
                    .animation(.easeInOut, value: progress)
            }
            .clipShape(Capsule())
            Text("\(currentXP) / \(maxXP) XP")
                .font(.caption)
                .foregroundColor(.primary)
        }
        .frame(height: 18)
    }
}
