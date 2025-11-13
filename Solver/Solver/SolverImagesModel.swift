//
//  SolverImagesModel.swift
//  Solver
//
//  Created by Zhao on 2025/11/13.
//

import UIKit

enum TileType: String, CaseIterable {
    case X = "X"
    case Y = "Y"
    case Z = "Z"
}

struct SolverImagesModel {
    var solverImage: UIImage
    var solverFaceValue: String
    var tileType: TileType
    
    static func getAllTiles() -> [[SolverImagesModel]] {
        return [
            [solcerImageX1, solcerImageX2, solcerImageX3, solcerImageX4, solcerImageX5, solcerImageX6, solcerImageX7, solcerImageX8, solcerImageX9],
            [solcerImageY1, solcerImageY2, solcerImageY3, solcerImageY4, solcerImageY5, solcerImageY6, solcerImageY7, solcerImageY8, solcerImageY9],
            [solcerImageZ1, solcerImageZ2, solcerImageZ3, solcerImageZ4, solcerImageZ5, solcerImageZ6, solcerImageZ7, solcerImageZ8, solcerImageZ9]
        ]
    }
    
    static func getTilesByType(_ type: TileType) -> [SolverImagesModel] {
        switch type {
        case .X:
            return [solcerImageX1, solcerImageX2, solcerImageX3, solcerImageX4, solcerImageX5, solcerImageX6, solcerImageX7, solcerImageX8, solcerImageX9]
        case .Y:
            return [solcerImageY1, solcerImageY2, solcerImageY3, solcerImageY4, solcerImageY5, solcerImageY6, solcerImageY7, solcerImageY8, solcerImageY9]
        case .Z:
            return [solcerImageZ1, solcerImageZ2, solcerImageZ3, solcerImageZ4, solcerImageZ5, solcerImageZ6, solcerImageZ7, solcerImageZ8, solcerImageZ9]
        }
    }
}



let solcerImageX1 = SolverImagesModel(solverImage: UIImage(named: "SolX 1")!, solverFaceValue: "1", tileType: .X)
let solcerImageX2 = SolverImagesModel(solverImage: UIImage(named: "SolX 2")!, solverFaceValue: "2", tileType: .X)
let solcerImageX3 = SolverImagesModel(solverImage: UIImage(named: "SolX 3")!, solverFaceValue: "3", tileType: .X)
let solcerImageX4 = SolverImagesModel(solverImage: UIImage(named: "SolX 4")!, solverFaceValue: "4", tileType: .X)
let solcerImageX5 = SolverImagesModel(solverImage: UIImage(named: "SolX 5")!, solverFaceValue: "5", tileType: .X)
let solcerImageX6 = SolverImagesModel(solverImage: UIImage(named: "SolX 6")!, solverFaceValue: "6", tileType: .X)
let solcerImageX7 = SolverImagesModel(solverImage: UIImage(named: "SolX 7")!, solverFaceValue: "7", tileType: .X)
let solcerImageX8 = SolverImagesModel(solverImage: UIImage(named: "SolX 8")!, solverFaceValue: "8", tileType: .X)
let solcerImageX9 = SolverImagesModel(solverImage: UIImage(named: "SolX 9")!, solverFaceValue: "9", tileType: .X)



let solcerImageY1 = SolverImagesModel(solverImage: UIImage(named: "SolY 1")!, solverFaceValue: "1", tileType: .Y)
let solcerImageY2 = SolverImagesModel(solverImage: UIImage(named: "SolY 2")!, solverFaceValue: "2", tileType: .Y)
let solcerImageY3 = SolverImagesModel(solverImage: UIImage(named: "SolY 3")!, solverFaceValue: "3", tileType: .Y)
let solcerImageY4 = SolverImagesModel(solverImage: UIImage(named: "SolY 4")!, solverFaceValue: "4", tileType: .Y)
let solcerImageY5 = SolverImagesModel(solverImage: UIImage(named: "SolY 5")!, solverFaceValue: "5", tileType: .Y)
let solcerImageY6 = SolverImagesModel(solverImage: UIImage(named: "SolY 6")!, solverFaceValue: "6", tileType: .Y)
let solcerImageY7 = SolverImagesModel(solverImage: UIImage(named: "SolY 7")!, solverFaceValue: "7", tileType: .Y)
let solcerImageY8 = SolverImagesModel(solverImage: UIImage(named: "SolY 8")!, solverFaceValue: "8", tileType: .Y)
let solcerImageY9 = SolverImagesModel(solverImage: UIImage(named: "SolY 9")!, solverFaceValue: "9", tileType: .Y)


let solcerImageZ1 = SolverImagesModel(solverImage: UIImage(named: "SolZ 1")!, solverFaceValue: "1", tileType: .Z)
let solcerImageZ2 = SolverImagesModel(solverImage: UIImage(named: "SolZ 2")!, solverFaceValue: "2", tileType: .Z)
let solcerImageZ3 = SolverImagesModel(solverImage: UIImage(named: "SolZ 3")!, solverFaceValue: "3", tileType: .Z)
let solcerImageZ4 = SolverImagesModel(solverImage: UIImage(named: "SolZ 4")!, solverFaceValue: "4", tileType: .Z)
let solcerImageZ5 = SolverImagesModel(solverImage: UIImage(named: "SolZ 5")!, solverFaceValue: "5", tileType: .Z)
let solcerImageZ6 = SolverImagesModel(solverImage: UIImage(named: "SolZ 6")!, solverFaceValue: "6", tileType: .Z)
let solcerImageZ7 = SolverImagesModel(solverImage: UIImage(named: "SolZ 7")!, solverFaceValue: "7", tileType: .Z)
let solcerImageZ8 = SolverImagesModel(solverImage: UIImage(named: "SolZ 8")!, solverFaceValue: "8", tileType: .Z)
let solcerImageZ9 = SolverImagesModel(solverImage: UIImage(named: "SolZ 9")!, solverFaceValue: "9", tileType: .Z)
