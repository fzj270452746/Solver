//
//  RecordsManager.swift
//  Solver
//
//  Created by Zhao on 2025/11/13.
//

import Foundation

struct GameRecord: Codable {
    let score: Int
    let mode: String
    let date: Date
    let id: UUID
    
    init(score: Int, mode: GameMode) {
        self.score = score
        self.mode = mode == .singleType ? "Single Type" : "Mixed Type"
        self.date = Date()
        self.id = UUID()
    }
}

class RecordsManager {
    static let shared = RecordsManager()
    
    let userDefaultsKey = "GameRecords"
    
    func saveRecord(_ record: GameRecord) {
        var records = getAllRecords()
        records.append(record)
        records.sort { $0.date > $1.date }
        
        if let encoded = try? JSONEncoder().encode(records) {
            UserDefaults.standard.set(encoded, forKey: userDefaultsKey)
        }
    }
    
    func getAllRecords() -> [GameRecord] {
        guard let data = UserDefaults.standard.data(forKey: userDefaultsKey),
              let records = try? JSONDecoder().decode([GameRecord].self, from: data) else {
            return []
        }
        return records
    }
    
    func deleteRecord(id: UUID) {
        var records = getAllRecords()
        records.removeAll { $0.id == id }
        
        if let encoded = try? JSONEncoder().encode(records) {
            UserDefaults.standard.set(encoded, forKey: userDefaultsKey)
        }
    }
    
    func deleteAllRecords() {
        UserDefaults.standard.removeObject(forKey: userDefaultsKey)
    }
}

