//
//  GameRecordsViewController.swift
//  Solver
//
//  Created by Zhao on 2025/11/13.
//

import UIKit

class GameRecordsViewController: BaseViewController {
    
    let backButton = BackButton()
    let titleLabel = UILabel()
    let tableView = UITableView()
    let clearAllButton = CustomButton(title: "Clear All Records", fontSize: 18, backgroundColor: .systemRed)
    let emptyLabel = UILabel()
    
    var records: [GameRecord] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        loadRecords()
    }
    
    func setupUI() {
        view.addSubview(backButton)
        backButton.translatesAutoresizingMaskIntoConstraints = false
        backButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
        
        titleLabel.text = "Game Records"
        titleLabel.font = UIFont.boldSystemFont(ofSize: 36)
        titleLabel.textColor = .white
        titleLabel.textAlignment = .center
        titleLabel.shadowColor = UIColor.black.withAlphaComponent(0.5)
        titleLabel.shadowOffset = CGSize(width: 0, height: 2)
        view.addSubview(titleLabel)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        tableView.backgroundColor = .clear
        tableView.separatorStyle = .none
        tableView.delegate = self
        tableView.dataSource = self
        tableView.register(RecordCell.self, forCellReuseIdentifier: "RecordCell")
        view.addSubview(tableView)
        tableView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(clearAllButton)
        clearAllButton.translatesAutoresizingMaskIntoConstraints = false
        clearAllButton.addTarget(self, action: #selector(clearAllRecords), for: .touchUpInside)
        
        emptyLabel.text = "No game records yet.\nPlay some games to see your scores here!"
        emptyLabel.font = UIFont.systemFont(ofSize: 18)
        emptyLabel.textColor = .white
        emptyLabel.textAlignment = .center
        emptyLabel.numberOfLines = 0
        emptyLabel.alpha = 0
        view.addSubview(emptyLabel)
        emptyLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            backButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 10),
            backButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            backButton.widthAnchor.constraint(equalToConstant: 44),
            backButton.heightAnchor.constraint(equalToConstant: 44),
            
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 15),
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            tableView.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 30),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            tableView.bottomAnchor.constraint(equalTo: clearAllButton.topAnchor, constant: -20),
            
            clearAllButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            clearAllButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            clearAllButton.widthAnchor.constraint(equalToConstant: 250),
            clearAllButton.heightAnchor.constraint(equalToConstant: 50),
            
            emptyLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            emptyLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            emptyLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 40),
            emptyLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -40)
        ])
    }
    
    func loadRecords() {
        records = RecordsManager.shared.getAllRecords()
        tableView.reloadData()
        
        if records.isEmpty {
            emptyLabel.alpha = 1
            clearAllButton.isHidden = true
        } else {
            emptyLabel.alpha = 0
            clearAllButton.isHidden = false
        }
    }
}

class RecordCell: UITableViewCell {
    
    let containerView = UIView()
    let scoreLabel = UILabel()
    let modeLabel = UILabel()
    let dateLabel = UILabel()
    let deleteButton = UIButton()
    
    var deleteAction: (() -> Void)?
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupCell()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func setupCell() {
        backgroundColor = .clear
        selectionStyle = .none
        
        containerView.backgroundColor = UIColor.white.withAlphaComponent(0.2)
        containerView.layer.cornerRadius = 12
        containerView.layer.borderWidth = 1
        containerView.layer.borderColor = UIColor.white.withAlphaComponent(0.3).cgColor
        contentView.addSubview(containerView)
        
        scoreLabel.font = UIFont.boldSystemFont(ofSize: 32)
        scoreLabel.textColor = .systemYellow
        containerView.addSubview(scoreLabel)
        
        modeLabel.font = UIFont.systemFont(ofSize: 16)
        modeLabel.textColor = .white
        containerView.addSubview(modeLabel)
        
        dateLabel.font = UIFont.systemFont(ofSize: 14)
        dateLabel.textColor = UIColor.white.withAlphaComponent(0.8)
        containerView.addSubview(dateLabel)
        
        let config = UIImage.SymbolConfiguration(pointSize: 20, weight: .semibold)
        deleteButton.setImage(UIImage(systemName: "trash.fill", withConfiguration: config), for: .normal)
        deleteButton.tintColor = .systemRed
        deleteButton.addTarget(self, action: #selector(deleteTapped), for: .touchUpInside)
        containerView.addSubview(deleteButton)
        
        containerView.translatesAutoresizingMaskIntoConstraints = false
        scoreLabel.translatesAutoresizingMaskIntoConstraints = false
        modeLabel.translatesAutoresizingMaskIntoConstraints = false
        dateLabel.translatesAutoresizingMaskIntoConstraints = false
        deleteButton.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            containerView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            containerView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            containerView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            containerView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            
            scoreLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 20),
            scoreLabel.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            
            modeLabel.leadingAnchor.constraint(equalTo: scoreLabel.trailingAnchor, constant: 20),
            modeLabel.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 15),
            
            dateLabel.leadingAnchor.constraint(equalTo: scoreLabel.trailingAnchor, constant: 20),
            dateLabel.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -15),
            
            deleteButton.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -20),
            deleteButton.centerYAnchor.constraint(equalTo: containerView.centerYAnchor),
            deleteButton.widthAnchor.constraint(equalToConstant: 40),
            deleteButton.heightAnchor.constraint(equalToConstant: 40)
        ])
    }
    
    func configure(with record: GameRecord) {
        scoreLabel.text = "\(record.score)"
        modeLabel.text = record.mode
        
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        dateLabel.text = formatter.string(from: record.date)
    }
    
    @objc func deleteTapped() {
        deleteAction?()
    }
}

