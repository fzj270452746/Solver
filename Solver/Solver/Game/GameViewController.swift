//
//  GameViewController.swift
//  Solver
//
//  Created by Zhao on 2025/11/13.
//

import UIKit

class GameViewController: BaseViewController {
    
    var gameMode: GameMode = .singleType
    
    let backButton = BackButton()
    let scoreLabel = UILabel()
    let gridContainerView = UIView()
    let separatorView = UIView()
    let bottomAreaView = UIView()
    let availableTilesLabel = UILabel()
    let availableTilesContainerView = UIView()
    let availableTilesScrollView = UIScrollView()
    let switchTypeButton = CustomButton(title: "Type: X", fontSize: 18, backgroundColor: .systemTeal)
    
    var gridButtons: [[UIButton]] = []
    var availableTileButtons: [UIButton] = []
    var selectedTile: SolverImagesModel?
    var selectedTileIndex: Int?
    
    var hasSetupGrid = false
    var containerWidthConstraint: NSLayoutConstraint?
    var containerLeadingConstraint: NSLayoutConstraint?
    var containerTrailingConstraint: NSLayoutConstraint?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if !hasSetupGrid {
            hasSetupGrid = true
            setupGridButtons()
            startGame()
        }
    }
    
    func setupUI() {
        view.addSubview(backButton)
        backButton.translatesAutoresizingMaskIntoConstraints = false
        backButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
        
        scoreLabel.text = "Score: 0"
        scoreLabel.font = UIFont.boldSystemFont(ofSize: 28)
        scoreLabel.textColor = .white
        scoreLabel.textAlignment = .center
        scoreLabel.shadowColor = UIColor.black.withAlphaComponent(0.5)
        scoreLabel.shadowOffset = CGSize(width: 0, height: 2)
        view.addSubview(scoreLabel)
        scoreLabel.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(gridContainerView)
        gridContainerView.translatesAutoresizingMaskIntoConstraints = false
        
        bottomAreaView.backgroundColor = UIColor.black.withAlphaComponent(0.2)
        bottomAreaView.layer.cornerRadius = 20
        bottomAreaView.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]
        view.addSubview(bottomAreaView)
        bottomAreaView.translatesAutoresizingMaskIntoConstraints = false
        
        separatorView.backgroundColor = UIColor.white.withAlphaComponent(0.5)
        separatorView.layer.shadowColor = UIColor.white.cgColor
        separatorView.layer.shadowOffset = CGSize(width: 0, height: 0)
        separatorView.layer.shadowRadius = 3
        separatorView.layer.shadowOpacity = 0.6
        bottomAreaView.addSubview(separatorView)
        separatorView.translatesAutoresizingMaskIntoConstraints = false
        
        availableTilesLabel.text = "SELECT A TILE"
        availableTilesLabel.font = UIFont.boldSystemFont(ofSize: 18)
        availableTilesLabel.textColor = .white
        availableTilesLabel.textAlignment = .center
        bottomAreaView.addSubview(availableTilesLabel)
        availableTilesLabel.translatesAutoresizingMaskIntoConstraints = false
        
        availableTilesScrollView.showsHorizontalScrollIndicator = false
        availableTilesScrollView.backgroundColor = .clear
        bottomAreaView.addSubview(availableTilesScrollView)
        availableTilesScrollView.translatesAutoresizingMaskIntoConstraints = false
        
        availableTilesScrollView.addSubview(availableTilesContainerView)
        availableTilesContainerView.translatesAutoresizingMaskIntoConstraints = false
        
        if gameMode == .singleType {
            bottomAreaView.addSubview(switchTypeButton)
            switchTypeButton.translatesAutoresizingMaskIntoConstraints = false
            switchTypeButton.addTarget(self, action: #selector(switchTypeTapped), for: .touchUpInside)
        }
        
        let gridSize: CGFloat = min(UIScreen.main.bounds.width, UIScreen.main.bounds.height) * 0.65
        
        NSLayoutConstraint.activate([
            backButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 10),
            backButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            backButton.widthAnchor.constraint(equalToConstant: 44),
            backButton.heightAnchor.constraint(equalToConstant: 44),
            
            scoreLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 15),
            scoreLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            gridContainerView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            gridContainerView.topAnchor.constraint(equalTo: scoreLabel.bottomAnchor, constant: 30),
            gridContainerView.widthAnchor.constraint(equalToConstant: gridSize),
            gridContainerView.heightAnchor.constraint(equalToConstant: gridSize),
            
            bottomAreaView.topAnchor.constraint(equalTo: gridContainerView.bottomAnchor, constant: 20),
            bottomAreaView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            bottomAreaView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            bottomAreaView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            separatorView.topAnchor.constraint(equalTo: bottomAreaView.topAnchor, constant: 15),
            separatorView.leadingAnchor.constraint(equalTo: bottomAreaView.leadingAnchor, constant: 30),
            separatorView.trailingAnchor.constraint(equalTo: bottomAreaView.trailingAnchor, constant: -30),
            separatorView.heightAnchor.constraint(equalToConstant: 2),
            
            availableTilesLabel.topAnchor.constraint(equalTo: separatorView.bottomAnchor, constant: 15),
            availableTilesLabel.centerXAnchor.constraint(equalTo: bottomAreaView.centerXAnchor),
            
            availableTilesScrollView.topAnchor.constraint(equalTo: availableTilesLabel.bottomAnchor, constant: 10),
            availableTilesScrollView.leadingAnchor.constraint(equalTo: bottomAreaView.leadingAnchor),
            availableTilesScrollView.trailingAnchor.constraint(equalTo: bottomAreaView.trailingAnchor),
            availableTilesScrollView.heightAnchor.constraint(equalToConstant: 75),
            
            availableTilesContainerView.topAnchor.constraint(equalTo: availableTilesScrollView.topAnchor),
            availableTilesContainerView.bottomAnchor.constraint(equalTo: availableTilesScrollView.bottomAnchor),
            availableTilesContainerView.heightAnchor.constraint(equalTo: availableTilesScrollView.heightAnchor)
        ])
        
        if gameMode == .singleType {
            NSLayoutConstraint.activate([
                switchTypeButton.topAnchor.constraint(equalTo: availableTilesScrollView.bottomAnchor, constant: 15),
                switchTypeButton.centerXAnchor.constraint(equalTo: bottomAreaView.centerXAnchor),
                switchTypeButton.widthAnchor.constraint(equalToConstant: 150),
                switchTypeButton.heightAnchor.constraint(equalToConstant: 50)
            ])
        }
    }
    
    func setupGridButtons() {
        for subview in gridContainerView.subviews {
            subview.removeFromSuperview()
        }
        gridButtons.removeAll()
        
        let buttonSize = gridContainerView.bounds.width / 3.2
        let spacing: CGFloat = 8
        
        for row in 0..<3 {
            var rowButtons: [UIButton] = []
            for col in 0..<3 {
                let button = UIButton()
                button.backgroundColor = UIColor.white.withAlphaComponent(0.2)
                button.layer.cornerRadius = 8
                button.layer.borderWidth = 2
                button.layer.borderColor = UIColor.white.withAlphaComponent(0.5).cgColor
                button.imageView?.contentMode = .scaleAspectFit
                button.contentEdgeInsets = UIEdgeInsets(top: 5, left: 5, bottom: 5, right: 5)
                button.tag = row * 3 + col
                button.addTarget(self, action: #selector(gridButtonTapped(_:)), for: .touchUpInside)
                
                gridContainerView.addSubview(button)
                button.translatesAutoresizingMaskIntoConstraints = false
                
                let xOffset = CGFloat(col) * (buttonSize + spacing)
                let yOffset = CGFloat(row) * (buttonSize + spacing)
                
                NSLayoutConstraint.activate([
                    button.leadingAnchor.constraint(equalTo: gridContainerView.leadingAnchor, constant: xOffset),
                    button.topAnchor.constraint(equalTo: gridContainerView.topAnchor, constant: yOffset),
                    button.widthAnchor.constraint(equalToConstant: buttonSize),
                    button.heightAnchor.constraint(equalToConstant: buttonSize)
                ])
                
                rowButtons.append(button)
            }
            gridButtons.append(rowButtons)
        }
    }
    
    func startGame() {
        GameManager.shared.startNewGame(mode: gameMode)
        updateUI()
    }
    
    func updateUI() {
        scoreLabel.text = "Score: \(GameManager.shared.score)"
        updateGrid()
        updateAvailableTiles()
        
        if gameMode == .singleType {
            switchTypeButton.setTitle("Type: \(GameManager.shared.currentTileType.rawValue)", for: .normal)
        }
    }
    
    func updateGrid() {
        for row in 0..<3 {
            for col in 0..<3 {
                let button = gridButtons[row][col]
                if let tile = GameManager.shared.gridTiles[row][col] {
                    button.setImage(tile.solverImage, for: .normal)
                    button.backgroundColor = UIColor.white.withAlphaComponent(0.3)
                    button.layer.borderColor = UIColor.white.withAlphaComponent(0.5).cgColor
                } else {
                    button.setImage(nil, for: .normal)
                    button.backgroundColor = UIColor.systemYellow.withAlphaComponent(0.4)
                    button.layer.borderColor = UIColor.systemYellow.cgColor
                }
            }
        }
    }
    
    func updateAvailableTiles() {
        // Remove old buttons and their constraints
        for subview in availableTilesContainerView.subviews {
            subview.removeFromSuperview()
        }
        availableTileButtons.removeAll()
        
        // Deactivate old container constraints
        containerWidthConstraint?.isActive = false
        containerLeadingConstraint?.isActive = false
        containerTrailingConstraint?.isActive = false
        
        let tiles = GameManager.shared.availableTiles
        let tileSize: CGFloat = 65
        let spacing: CGFloat = 12
        let leftPadding: CGFloat = 20
        
        var totalWidth: CGFloat = leftPadding
        
        for (index, tile) in tiles.enumerated() {
            let button = UIButton()
            button.setImage(tile.solverImage, for: .normal)
            button.backgroundColor = UIColor.white.withAlphaComponent(0.3)
            button.layer.cornerRadius = 8
            button.layer.borderWidth = 2
            button.layer.borderColor = UIColor.white.withAlphaComponent(0.6).cgColor
            button.imageView?.contentMode = .scaleAspectFit
            button.contentEdgeInsets = UIEdgeInsets(top: 5, left: 5, bottom: 5, right: 5)
            button.tag = index
            button.addTarget(self, action: #selector(availableTileTapped(_:)), for: .touchUpInside)
            
            availableTilesContainerView.addSubview(button)
            button.translatesAutoresizingMaskIntoConstraints = false
            
            let xOffset = totalWidth
            
            NSLayoutConstraint.activate([
                button.leadingAnchor.constraint(equalTo: availableTilesContainerView.leadingAnchor, constant: xOffset),
                button.centerYAnchor.constraint(equalTo: availableTilesContainerView.centerYAnchor),
                button.widthAnchor.constraint(equalToConstant: tileSize),
                button.heightAnchor.constraint(equalToConstant: tileSize)
            ])
            
            totalWidth += tileSize + spacing
            availableTileButtons.append(button)
            
            button.alpha = 0
            button.transform = CGAffineTransform(scaleX: 0.5, y: 0.5)
            UIView.animate(withDuration: 0.4, delay: Double(index) * 0.08, usingSpringWithDamping: 0.6, initialSpringVelocity: 0.3, options: .curveEaseOut, animations: {
                button.alpha = 1
                button.transform = .identity
            })
        }
        
        totalWidth += leftPadding - spacing
        
        // Create and activate new container constraints
        containerWidthConstraint = availableTilesContainerView.widthAnchor.constraint(equalToConstant: totalWidth)
        containerLeadingConstraint = availableTilesContainerView.leadingAnchor.constraint(equalTo: availableTilesScrollView.leadingAnchor)
        containerTrailingConstraint = availableTilesContainerView.trailingAnchor.constraint(equalTo: availableTilesScrollView.trailingAnchor)
        
        containerWidthConstraint?.isActive = true
        containerLeadingConstraint?.isActive = true
        containerTrailingConstraint?.isActive = true
        
        availableTilesScrollView.contentSize = CGSize(width: totalWidth, height: 75)
    }
}

