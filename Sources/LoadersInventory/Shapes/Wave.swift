//
//  File.swift
//  LoadersInventory
//
//  Created by saket bhushan on 17/12/25.
//

import SwiftUI

struct Wave: Shape {
    
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.minX, y: rect.minY)) // Top left
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY)) // Top right
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY)) // Bottom right

                // Add a curve at the bottom using a Quadratic Bézier curve
        path.addQuadCurve(
            to: CGPoint(x: rect.midX, y: rect.maxY),
                control: CGPoint(x: rect.midX + (rect.midX/2), y: rect.maxY - 100) // Control point pulls the curve upwards
)
        
        path.addQuadCurve(
                to: CGPoint(x: rect.minX, y: rect.maxY),
                control: CGPoint(x: rect.midX - (rect.midX/2), y: rect.maxY - 100) // Control point pulls the curve upwards
)

                path.closeSubpath() // Connects the last point back to the start
                return path
    }
}

#Preview {
    Wave()
        .fill(Color.blue)
        .frame(height: 200) // Set a specific height for the view
        .ignoresSafeArea(.all, edges: .top) // Extend into the safe area if needed
}
