//
//  MainMenuViewController+Actions.swift
//  Solver
//
//  Created by Zhao on 2025/11/13.
//

import UIKit

extension MainMenuViewController {
    
    @objc func startSingleMode() {
        let gameVC = GameViewController()
        gameVC.gameMode = .singleType
        gameVC.modalPresentationStyle = .fullScreen
        present(gameVC, animated: true)
    }
    
    @objc func startMixedMode() {
        let gameVC = GameViewController()
        gameVC.gameMode = .mixedType
        gameVC.modalPresentationStyle = .fullScreen
        present(gameVC, animated: true)
    }
    
    @objc func showRecords() {
        let recordsVC = GameRecordsViewController()
        recordsVC.modalPresentationStyle = .fullScreen
        present(recordsVC, animated: true)
    }
    
    @objc func showRules() {
        let alert = UIAlertController(title: "How to Play", message: """
        Welcome to Mahjong Solver!
        
        Objective:
        Place tiles correctly to form consecutive sequences and earn points!
        
        Game Rules:
        • A 3×3 grid appears with THREE empty spaces (one per row or column)
        • Each row or column has 2 tiles and 1 empty space
        • Select a tile from the bottom options
        • Tap an empty space (yellow) to place it
        • If you complete a line correctly, you earn 10 points! ✅
        • After placing any tile (correct or wrong), the game automatically refreshes to a new round
        
        Game Modes:
        
        Single Type Mode:
        • All tiles must be the same type (X, Y, or Z)
        • Tap the type button to switch between tile types
        • Match three consecutive numbers of the same type
        
        Mixed Type Mode:
        • Tiles can be any type
        • Only consecutive numbers matter
        • More challenging and varied gameplay
        
        💡 Strategy:
        • Look for the missing number in each line
        • Choose carefully to maximize your score
        • Keep playing to beat your high score!
        
        Good luck and have fun!
        """, preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "Got it!", style: .default))
        present(alert, animated: true)
    }
}

