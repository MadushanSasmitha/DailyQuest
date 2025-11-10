// AvatarScene.swift
// DailyQuest

import SpriteKit

final class AvatarScene: SKScene {
    private var hero: SKSpriteNode!

    override func didMove(to view: SKView) {
        backgroundColor = .clear
        if hero == nil {
            let size: CGFloat = 80
            hero = SKSpriteNode(color: .systemPurple, size: CGSize(width: size, height: size))
            hero.name = "hero"
            hero.position = CGPoint(x: frame.midX, y: frame.midY)
            addChild(hero)
        }
    }

    func playLevelUpAnimation() {
        guard let hero else { return }
        let up = SKAction.scale(to: 1.3, duration: 0.15)
        let down = SKAction.scale(to: 1.0, duration: 0.15)
        let colorize = SKAction.colorize(with: .systemGreen, colorBlendFactor: 0.6, duration: 0.2)
        let uncolor = SKAction.colorize(withColorBlendFactor: 0.0, duration: 0.2)
        let seq = SKAction.sequence([up, down, colorize, uncolor])
        hero.run(seq)
    }
}
