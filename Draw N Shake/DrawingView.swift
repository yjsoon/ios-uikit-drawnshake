//
//  DrawingView.swift
//  Draw N Shake
//
//  Created by YJ Soon on 30/10/25.
//


import UIKit

class DrawingView: UIView {
    
    var strokes: [Stroke] = []
    private var currentStroke: Stroke?
    private var currentStrokeLayer: CAShapeLayer?
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .white
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func draw(_ rect: CGRect) {
        guard let context = UIGraphicsGetCurrentContext() else { return }
        
        // Only draw completed strokes
        for stroke in strokes {
            guard stroke.points.count > 1 else { continue }
            
            context.setStrokeColor(stroke.color.cgColor)
            context.setLineWidth(stroke.lineWidth)
            context.setLineCap(.round)
            context.setLineJoin(.round)
            
            context.move(to: stroke.points[0])
            for point in stroke.points.dropFirst() {
                context.addLine(to: point)
            }
            context.strokePath()
        }
    }
    
    private func updateCurrentStrokeLayer() {
        guard let stroke = currentStroke, stroke.points.count > 1 else { return }
        
        // Create or update path
        let path = UIBezierPath()
        path.move(to: stroke.points[0])
        for point in stroke.points.dropFirst() {
            path.addLine(to: point)
        }
        
        // Create layer if doesn't exist
        if currentStrokeLayer == nil {
            let layer = CAShapeLayer()
            layer.strokeColor = stroke.color.cgColor
            layer.fillColor = nil
            layer.lineWidth = stroke.lineWidth
            layer.lineCap = .round
            layer.lineJoin = .round
            self.layer.addSublayer(layer)
            currentStrokeLayer = layer
        }
        
        // Update the path (much faster than recreating the layer)
        currentStrokeLayer?.path = path.cgPath
    }
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        let point = touch.location(in: self)
        currentStroke = Stroke(points: [point])
        currentStrokeLayer = nil
    }
    
    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        let point = touch.location(in: self)
        currentStroke?.points.append(point)
        updateCurrentStrokeLayer()
    }
    
    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        if let stroke = currentStroke {
            strokes.append(stroke)
            // Convert current stroke layer to permanent drawing
            currentStrokeLayer?.removeFromSuperlayer()
            currentStrokeLayer = nil
            currentStroke = nil
            setNeedsDisplay()
        }
    }
    
    override func touchesCancelled(_ touches: Set<UITouch>, with event: UIEvent?) {
        touchesEnded(touches, with: event)
    }
    
    func clearAll() {
        strokes.removeAll()
        currentStroke = nil
        currentStrokeLayer?.removeFromSuperlayer()
        currentStrokeLayer = nil
        setNeedsDisplay()
    }
}