//
//  ViewController.swift
//  Draw N Shake
//
//  Created by YJ Soon on 30/10/25.
//

import UIKit

class ViewController: UIViewController {
    
    let drawingView = DrawingView()
    let clearButton = UIButton()
    let instructionLabel = UILabel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupViews()
        setupConstraints()
    }
    
    func setupViews() {
        view.backgroundColor = .systemBackground
        
        // Drawing view setup
        drawingView.layer.borderColor = UIColor.systemGray3.cgColor
        drawingView.layer.borderWidth = 2
        drawingView.layer.cornerRadius = 12
        drawingView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(drawingView)
        
        // Clear button setup
        clearButton.setTitle("Clear", for: .normal)
        clearButton.setTitleColor(.systemRed, for: .normal)
        clearButton.addTarget(self, action: #selector(clearButtonTapped), for: .touchUpInside)
        clearButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(clearButton)
        
        // Instruction label setup
        instructionLabel.text = "Draw!"
        instructionLabel.textAlignment = .center
        instructionLabel.font = .systemFont(ofSize: 16, weight: .medium)
        instructionLabel.textColor = .systemGray
        instructionLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(instructionLabel)
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            // Instruction label at top
            instructionLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            instructionLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            // Drawing view in center
            drawingView.topAnchor.constraint(equalTo: instructionLabel.bottomAnchor, constant: 20),
            drawingView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            drawingView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            drawingView.bottomAnchor.constraint(equalTo: clearButton.topAnchor, constant: -20),
            
            // Clear button at bottom
            clearButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            clearButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            clearButton.heightAnchor.constraint(equalToConstant: 44)
        ])
    }
    
    @objc func clearButtonTapped() {
        drawingView.clearAll()
    }
}

