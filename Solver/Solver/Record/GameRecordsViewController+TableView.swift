//
//  GameRecordsViewController+TableView.swift
//  Solver
//
//  Created by Zhao on 2025/11/13.
//

import UIKit

extension GameRecordsViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return records.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "RecordCell", for: indexPath) as! RecordCell
        let record = records[indexPath.row]
        cell.configure(with: record)
        
        cell.deleteAction = { [weak self] in
            self?.deleteRecord(at: indexPath)
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 90
    }
    
    @objc func backButtonTapped() {
        dismiss(animated: true)
    }
    
    @objc func clearAllRecords() {
        let alert = UIAlertController(title: "Clear All Records", message: "Are you sure you want to delete all game records? This action cannot be undone.", preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "Delete All", style: .destructive, handler: { _ in
            RecordsManager.shared.deleteAllRecords()
            self.loadRecords()
        }))
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        
        present(alert, animated: true)
    }
    
    func deleteRecord(at indexPath: IndexPath) {
        let record = records[indexPath.row]
        
        let alert = UIAlertController(title: "Delete Record", message: "Are you sure you want to delete this record?", preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "Delete", style: .destructive, handler: { _ in
            RecordsManager.shared.deleteRecord(id: record.id)
            self.records.remove(at: indexPath.row)
            
            self.tableView.deleteRows(at: [indexPath], with: .fade)
            
            if self.records.isEmpty {
                UIView.animate(withDuration: 0.3) {
                    self.emptyLabel.alpha = 1
                    self.clearAllButton.isHidden = true
                }
            }
        }))
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        
        present(alert, animated: true)
    }
}

