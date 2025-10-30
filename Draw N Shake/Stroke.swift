//
//  Stroke.swift
//  Draw N Shake
//
//  Created by YJ Soon on 30/10/25.
//


import UIKit

struct Stroke {
    var points: [CGPoint]
    var color: UIColor
    var lineWidth: CGFloat
    
    init(points: [CGPoint] = [], color: UIColor = .black, lineWidth: CGFloat = 3.0) {
        self.points = points
        self.color = color
        self.lineWidth = lineWidth
    }
}