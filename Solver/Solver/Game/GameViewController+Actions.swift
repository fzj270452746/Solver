//
//  GameViewController+Actions.swift
//  Solver
//
//  Created by Zhao on 2025/11/13.
//

import UIKit

extension GameViewController {
    
    @objc func backButtonTapped() {
        let alert = UIAlertController(title: "Quit Game", message: "Do you want to save your score and quit?", preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "Save & Quit", style: .default, handler: { _ in
            if GameManager.shared.score > 0 {
                let record = GameRecord(score: GameManager.shared.score, mode: self.gameMode)
                RecordsManager.shared.saveRecord(record)
            }
            self.dismiss(animated: true)
        }))
        
        alert.addAction(UIAlertAction(title: "Quit Without Saving", style: .destructive, handler: { _ in
            self.dismiss(animated: true)
        }))
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        
        present(alert, animated: true)
    }
    
    @objc func switchTypeTapped() {
        GameManager.shared.switchTileType()
        GameManager.shared.generateNewRound()
        updateUI()
        
        UIView.transition(with: switchTypeButton, duration: 0.3, options: .transitionFlipFromTop, animations: {
            self.switchTypeButton.setTitle("Type: \(GameManager.shared.currentTileType.rawValue)", for: .normal)
        })
    }
    
    @objc func availableTileTapped(_ sender: UIButton) {
        let index = sender.tag
        selectedTile = GameManager.shared.availableTiles[index]
        selectedTileIndex = index
        
        for (idx, button) in availableTileButtons.enumerated() {
            if idx == index {
                UIView.animate(withDuration: 0.2) {
                    button.layer.borderColor = UIColor.systemGreen.cgColor
                    button.layer.borderWidth = 4
                    button.transform = CGAffineTransform(scaleX: 1.1, y: 1.1)
                }
            } else {
                UIView.animate(withDuration: 0.2) {
                    button.layer.borderColor = UIColor.white.withAlphaComponent(0.6).cgColor
                    button.layer.borderWidth = 2
                    button.transform = .identity
                }
            }
        }
    }
    
    @objc func gridButtonTapped(_ sender: UIButton) {
        guard let selectedTile = selectedTile else {
            showAlert(title: "No Tile Selected", message: "Please select a tile from the bottom first.")
            return
        }
        
        let tag = sender.tag
        let row = tag / 3
        let col = tag % 3
        
        // Check if this is an empty position
        let isEmptyPosition = GameManager.shared.emptyPositions.contains(where: { $0.row == row && $0.col == col })
        
        if !isEmptyPosition {
            showAlert(title: "Invalid Position", message: "Please tap an empty space (yellow).")
            return
        }
        
        let success = GameManager.shared.placeTile(selectedTile, at: (row, col))
        
        if success {
            // Correct tile placed
            animateTilePlacement(at: sender) {
                self.showMatchAnimation()
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                    // Refresh and start new round
                    GameManager.shared.generateNewRound()
                    self.updateUI()
                    self.selectedTile = nil
                    self.selectedTileIndex = nil
                    self.clearTileSelection()
                }
            }
        } else {
            // Wrong tile placed - still refresh to next round (no score added)
            animateTilePlacement(at: sender) {
                // Just update the grid to show the placed tile briefly
                self.updateGrid()
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    // Refresh and start new round
                    GameManager.shared.generateNewRound()
                    self.updateUI()
                    self.selectedTile = nil
                    self.selectedTileIndex = nil
                    self.clearTileSelection()
                }
            }
        }
    }
    
    func clearTileSelection() {
        for button in availableTileButtons {
            UIView.animate(withDuration: 0.2) {
                button.layer.borderColor = UIColor.white.withAlphaComponent(0.6).cgColor
                button.layer.borderWidth = 2
                button.transform = .identity
            }
        }
    }
    
    func animateTilePlacement(at button: UIButton, completion: @escaping () -> Void) {
        UIView.animate(withDuration: 0.3, animations: {
            button.transform = CGAffineTransform(scaleX: 1.2, y: 1.2)
        }) { _ in
            UIView.animate(withDuration: 0.2, animations: {
                button.transform = .identity
            }) { _ in
                self.updateGrid()
                completion()
            }
        }
    }
    
    func showMatchAnimation() {
        let successLabel = UILabel()
        successLabel.text = "+10"
        successLabel.font = UIFont.boldSystemFont(ofSize: 60)
        successLabel.textColor = .systemGreen
        successLabel.textAlignment = .center
        successLabel.alpha = 0
        view.addSubview(successLabel)
        
        successLabel.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            successLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            successLabel.centerYAnchor.constraint(equalTo: gridContainerView.centerYAnchor)
        ])
        
        UIView.animate(withDuration: 0.5, animations: {
            successLabel.alpha = 1
            successLabel.transform = CGAffineTransform(scaleX: 1.5, y: 1.5)
        }) { _ in
            UIView.animate(withDuration: 0.3, delay: 0.2, animations: {
                successLabel.alpha = 0
                successLabel.transform = CGAffineTransform(translationX: 0, y: -50)
            }) { _ in
                successLabel.removeFromSuperview()
            }
        }
        
        updateUI()
    }
    
    func showNoMatchAnimation() {
        let failLabel = UILabel()
        failLabel.text = "No Match!"
        failLabel.font = UIFont.boldSystemFont(ofSize: 40)
        failLabel.textColor = .systemRed
        failLabel.textAlignment = .center
        failLabel.alpha = 0
        view.addSubview(failLabel)
        
        failLabel.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            failLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            failLabel.centerYAnchor.constraint(equalTo: gridContainerView.centerYAnchor)
        ])
        
        UIView.animate(withDuration: 0.3, animations: {
            failLabel.alpha = 1
        }) { _ in
            UIView.animate(withDuration: 0.3, delay: 0.5, animations: {
                failLabel.alpha = 0
            }) { _ in
                failLabel.removeFromSuperview()
            }
        }
    }
    
    func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}

