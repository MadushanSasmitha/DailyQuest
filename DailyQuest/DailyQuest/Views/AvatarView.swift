// AvatarView.swift
// DailyQuest

import SwiftUI
import SpriteKit

struct AvatarView: View {
    @State private var scene = AvatarScene()
    @State private var levelUpObserver: NSObjectProtocol?

    var body: some View {
        VStack(spacing: 16) {
            SpriteView(scene: scene)
                .frame(width: 300, height: 300)
                .background(.thinMaterial)
                .clipShape(RoundedRectangle(cornerRadius: 16))

            Text("Your Avatar")
                .font(.headline)
            Text("Completing tasks grants XP and levels.")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .padding()
        .navigationTitle("Avatar")
        .onAppear {
            scene.scaleMode = .resizeFill
            levelUpObserver = NotificationCenter.default.addObserver(forName: .didLevelUp, object: nil, queue: .main) { _ in
                scene.playLevelUpAnimation()
            }
        }
        .onDisappear {
            if let obs = levelUpObserver { NotificationCenter.default.removeObserver(obs) }
        }
    }
}
