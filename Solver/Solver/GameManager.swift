
import UIKit

enum GameMode {
    case singleType
    case mixedType
}

class GameManager {
    static let shared = GameManager()
    
    var currentMode: GameMode = .singleType
    var currentTileType: TileType = .X
    var score: Int = 0
    var gridTiles: [[SolverImagesModel?]] = Array(repeating: Array(repeating: nil, count: 3), count: 3)
    var emptyPositions: [(row: Int, col: Int)] = []
    var isRowOriented: Bool = true // true if empty spaces are in rows, false if in columns
    var availableTiles: [SolverImagesModel] = []
    var correctTiles: [SolverImagesModel] = [] // The correct tiles for each empty position
    
    func startNewGame(mode: GameMode) {
        currentMode = mode
        score = 0
        generateNewRound()
    }
    
    func generateNewRound() {
        gridTiles = Array(repeating: Array(repeating: nil, count: 3), count: 3)
        
        if currentMode == .singleType {
            generateSingleTypeRound()
        } else {
            generateMixedTypeRound()
        }
        
        generateAvailableTiles()
    }
    
    func generateSingleTypeRound() {
        let tiles = SolverImagesModel.getTilesByType(currentTileType)
        emptyPositions.removeAll()
        correctTiles.removeAll()
        
        // Randomly decide if empty spaces are in rows or columns
        isRowOriented = Bool.random()
        
        // For each line (row or column), place two consecutive tiles and leave one empty
        for lineIndex in 0..<3 {
            let emptyIndex = Int.random(in: 0..<3)
            let consecutiveStart = Int.random(in: 0..<7) // 0-6 for tiles 1-9
            
            // Generate three consecutive tile indices
            // Empty can be at start [?, n, n+1], middle [n, ?, n+1], or end [n, n+1, ?]
            let threeConsecutiveIndices = [consecutiveStart, consecutiveStart + 1, consecutiveStart + 2]
            
            // Store empty position
            if isRowOriented {
                emptyPositions.append((lineIndex, emptyIndex))
            } else {
                emptyPositions.append((emptyIndex, lineIndex))
            }
            
            // Place tiles except at empty position
            for position in 0..<3 {
                if position != emptyIndex {
                    let tileIndex = threeConsecutiveIndices[position]
                    let tile = tiles[tileIndex]
                    
                    if isRowOriented {
                        gridTiles[lineIndex][position] = tile
                    } else {
                        gridTiles[position][lineIndex] = tile
                    }
                }
            }
            
            // Store the correct tile for this empty position
            let correctTileIndex = threeConsecutiveIndices[emptyIndex]
            correctTiles.append(tiles[correctTileIndex])
        }
    }
    
    func generateMixedTypeRound() {
        emptyPositions.removeAll()
        correctTiles.removeAll()
        
        // Randomly decide if empty spaces are in rows or columns
        isRowOriented = Bool.random()
        
        // For each line (row or column), place two consecutive tiles and leave one empty
        for lineIndex in 0..<3 {
            let emptyIndex = Int.random(in: 0..<3)
            let consecutiveStart = Int.random(in: 0..<7)
            
            // For mixed mode, can use any tile type
            let typeForLine = TileType.allCases.randomElement()!
            let tilesForLine = SolverImagesModel.getTilesByType(typeForLine)
            
            // Generate three consecutive tile indices
            let threeConsecutiveIndices = [consecutiveStart, consecutiveStart + 1, consecutiveStart + 2]
            
            // Store empty position
            if isRowOriented {
                emptyPositions.append((lineIndex, emptyIndex))
            } else {
                emptyPositions.append((emptyIndex, lineIndex))
            }
            
            // Place tiles except at empty position
            for position in 0..<3 {
                if position != emptyIndex {
                    let tileIndex = threeConsecutiveIndices[position]
                    let tile = tilesForLine[tileIndex]
                    
                    if isRowOriented {
                        gridTiles[lineIndex][position] = tile
                    } else {
                        gridTiles[position][lineIndex] = tile
                    }
                }
            }
            
            // Store the correct tile for this empty position
            let correctTileIndex = threeConsecutiveIndices[emptyIndex]
            correctTiles.append(tilesForLine[correctTileIndex])
        }
    }
    
    func generateAvailableTiles() {
        availableTiles.removeAll()
        
        // Add all correct tiles
        availableTiles.append(contentsOf: correctTiles)
        
        // Add 5-8 random tiles
        let randomCount = Int.random(in: 5...8)
        let allTiles = currentMode == .singleType ? 
            SolverImagesModel.getTilesByType(currentTileType) : 
            SolverImagesModel.getAllTiles().flatMap { $0 }
        
        // 创建一个候选列表，排除已添加的麻将
        var candidateTiles: [SolverImagesModel] = []
        for tile in allTiles {
            let isDuplicate = availableTiles.contains(where: { 
                $0.solverFaceValue == tile.solverFaceValue && $0.tileType == tile.tileType 
            })
            if !isDuplicate {
                candidateTiles.append(tile)
            }
        }
        
        // 从候选列表中随机选择，避免死循环
        let actualCount = min(randomCount, candidateTiles.count)
        for _ in 0..<actualCount {
            if let randomTile = candidateTiles.randomElement() {
                availableTiles.append(randomTile)
                // 从候选列表中移除已选择的麻将，避免重复
                candidateTiles.removeAll(where: { 
                    $0.solverFaceValue == randomTile.solverFaceValue && $0.tileType == randomTile.tileType 
                })
            }
        }
        
        availableTiles.shuffle()
    }
    
    func placeTile(_ tile: SolverImagesModel, at position: (row: Int, col: Int)) -> Bool {
        // Check if this is an empty position
        guard emptyPositions.contains(where: { $0.row == position.row && $0.col == position.col }) else {
            return false
        }
        
        gridTiles[position.row][position.col] = tile
        
        // Remove this position from empty positions
        emptyPositions.removeAll { $0.row == position.row && $0.col == position.col }
        
        // Check if the line is now complete
        if isLineComplete(for: position) {
            score += 10
            return true
        }
        
        return false
    }
    
    func isLineComplete(for position: (row: Int, col: Int)) -> Bool {
        if isRowOriented {
            // Check the row
            return isConsecutiveSequence(tiles: [
                gridTiles[position.row][0],
                gridTiles[position.row][1],
                gridTiles[position.row][2]
            ])
        } else {
            // Check the column
            return isConsecutiveSequence(tiles: [
                gridTiles[0][position.col],
                gridTiles[1][position.col],
                gridTiles[2][position.col]
            ])
        }
    }
    
    func checkForMatch() -> Bool {
        // Check rows
        for row in 0..<3 {
            if isConsecutiveSequence(tiles: [gridTiles[row][0], gridTiles[row][1], gridTiles[row][2]]) {
                return true
            }
        }
        
        // Check columns
        for col in 0..<3 {
            if isConsecutiveSequence(tiles: [gridTiles[0][col], gridTiles[1][col], gridTiles[2][col]]) {
                return true
            }
        }
        
        return false
    }
    
    func isConsecutiveSequence(tiles: [SolverImagesModel?]) -> Bool {
        guard let tile1 = tiles[0], let tile2 = tiles[1], let tile3 = tiles[2] else {
            return false
        }
        
        if currentMode == .singleType {
            if tile1.tileType != tile2.tileType || tile2.tileType != tile3.tileType {
                return false
            }
        }
        
        let values = [Int(tile1.solverFaceValue)!, Int(tile2.solverFaceValue)!, Int(tile3.solverFaceValue)!].sorted()
        
        return values[1] - values[0] == 1 && values[2] - values[1] == 1
    }
    
    func switchTileType() {
        let types = TileType.allCases
        if let currentIndex = types.firstIndex(of: currentTileType) {
            let nextIndex = (currentIndex + 1) % types.count
            currentTileType = types[nextIndex]
        }
    }
}

