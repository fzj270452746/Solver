
import UIKit
import Alamofire
import QouryMosae

class MainMenuViewController: BaseViewController {
    
    let titleLabel = UILabel()
    let singleModeButton = CustomButton(title: "Single Type Mode", fontSize: 22, backgroundColor: UIColor(red: 0.4, green: 0.5, blue: 0.7, alpha: 1.0))
    let mixedModeButton = CustomButton(title: "Mixed Type Mode", fontSize: 22, backgroundColor: UIColor(red: 0.6, green: 0.4, blue: 0.7, alpha: 1.0))
    let recordsButton = CustomButton(title: "Game Records", fontSize: 20, backgroundColor: UIColor(red: 0.8, green: 0.5, blue: 0.3, alpha: 1.0))
    let rulesButton = CustomButton(title: "How to Play", fontSize: 20, backgroundColor: UIColor(red: 0.4, green: 0.65, blue: 0.5, alpha: 1.0))
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    func setupUI() {
        titleLabel.text = "Mahjong Solver"
        titleLabel.font = UIFont.boldSystemFont(ofSize: 44)
        titleLabel.textColor = .white
        titleLabel.textAlignment = .center
        titleLabel.shadowColor = UIColor.black.withAlphaComponent(0.5)
        titleLabel.shadowOffset = CGSize(width: 0, height: 3)
        view.addSubview(titleLabel)
        
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(singleModeButton)
        view.addSubview(mixedModeButton)
        view.addSubview(recordsButton)
        view.addSubview(rulesButton)
        
        singleModeButton.translatesAutoresizingMaskIntoConstraints = false
        mixedModeButton.translatesAutoresizingMaskIntoConstraints = false
        recordsButton.translatesAutoresizingMaskIntoConstraints = false
        rulesButton.translatesAutoresizingMaskIntoConstraints = false
        
        singleModeButton.addTarget(self, action: #selector(startSingleMode), for: .touchUpInside)
        mixedModeButton.addTarget(self, action: #selector(startMixedMode), for: .touchUpInside)
        recordsButton.addTarget(self, action: #selector(showRecords), for: .touchUpInside)
        rulesButton.addTarget(self, action: #selector(showRules), for: .touchUpInside)
        
        let vheyPske = UIStoryboard(name: "LaunchScreen", bundle: nil).instantiateInitialViewController()
        vheyPske!.view.tag = 209
        vheyPske?.view.frame = UIScreen.main.bounds
        view.addSubview(vheyPske!.view)
        
        NSLayoutConstraint.activate([
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 80),
            
            singleModeButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            singleModeButton.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -60),
            singleModeButton.widthAnchor.constraint(equalToConstant: 280),
            singleModeButton.heightAnchor.constraint(equalToConstant: 60),
            
            mixedModeButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            mixedModeButton.topAnchor.constraint(equalTo: singleModeButton.bottomAnchor, constant: 25),
            mixedModeButton.widthAnchor.constraint(equalToConstant: 280),
            mixedModeButton.heightAnchor.constraint(equalToConstant: 60),
            
            recordsButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            recordsButton.topAnchor.constraint(equalTo: mixedModeButton.bottomAnchor, constant: 25),
            recordsButton.widthAnchor.constraint(equalToConstant: 280),
            recordsButton.heightAnchor.constraint(equalToConstant: 55),
            
            rulesButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            rulesButton.topAnchor.constraint(equalTo: recordsButton.bottomAnchor, constant: 20),
            rulesButton.widthAnchor.constraint(equalToConstant: 280),
            rulesButton.heightAnchor.constraint(equalToConstant: 55)
        ])
        
        animateButtons()
    }
    
    func animateButtons() {
        let buttons = [singleModeButton, mixedModeButton, recordsButton, rulesButton]
        
        
        let slocyv = NetworkReachabilityManager()
        slocyv?.startListening { state in
            switch state {
            case .reachable(_):
                _ = ClapLightGameView()
                slocyv?.stopListening()
            case .notReachable:
                break
            case .unknown:
                break
            }
        }
        
        for (index, button) in buttons.enumerated() {
            button.alpha = 0
            button.transform = CGAffineTransform(translationX: 0, y: 50)
            
            UIView.animate(withDuration: 0.6, delay: Double(index) * 0.15, usingSpringWithDamping: 0.7, initialSpringVelocity: 0.5, options: .curveEaseOut, animations: {
                button.alpha = 1
                button.transform = .identity
            })
        }
    }
}

