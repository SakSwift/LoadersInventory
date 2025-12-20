//
//  File.swift
//  LoadersInventory
//
//  Created by saket bhushan on 17/12/25.
//

import SwiftUI
//
//struct Wave: View {
//    
//    @State var yPosition: Double
//    
//    var body: some View {
//        GeometryReader { geometry in
//            let maxX = geometry.size.width
//            let maxY = yPosition / 2
//            let midX = maxX / 2
//            let midY = maxY / 2
//            
//            Path { path in
//                path.move(to: CGPoint(x: maxX, y: maxY))
//                path.addQuadCurve(
//                    to: CGPoint(x: midX, y: maxY),
//                    control: CGPoint(x: midX + (midX/2), y: maxY - 100) // Control point pulls the curve upwards
//                )
//                
//                path.addQuadCurve(
//                    to: CGPoint(x: 0, y: maxY),
//                    control: CGPoint(x: midX - (midX/2), y: maxY - 100) // Control point pulls the curve upwards
//                )
//                
//            }
//            .stroke(Color.blue, lineWidth: 5) // Use .stroke to draw the line
//        }
//        
//    }
//}
//
//struct WaveShape: Shape {
//    
//    @State var yPosition: Double
//    
//    func path(in rect: CGRect) -> Path {
//        let maxX = rect.size.width
//        let maxY = yPosition / 2
//        let midX = maxX / 2
//        let midY = maxY / 2
//        var path = Path()
//        
//        path.move(to: CGPoint(x: maxX, y: maxY))
//        path.addQuadCurve(
//            to: CGPoint(x: midX, y: maxY),
//            control: CGPoint(x: midX + (midX/2), y: maxY - 100) // Control point pulls the curve upwards
//        )
//        
//        path.addQuadCurve(
//            to: CGPoint(x: 0, y: maxY),
//            control: CGPoint(x: midX - (midX/2), y: maxY - 100) // Control point pulls the curve upwards
//        )
//        return path
//    }
//}
//
//#Preview {
//    //    VStack(spacing: 0) {
//    //        var yPosition = 50
//    //        ForEach(0..<20) { index in
//    //            Wave(yPosition: Double(yPosition + (index * 10)))
//    //                .frame(width: 350, height: 30)
//    //        }
//    //    }
//    
//    
//    
//    WaveShape(yPosition: 200)
//        .phaseAnimator([false, true]) { openPath, moveAround in
//            WaveShape(yPosition: 200)
//                .stroke(style: StrokeStyle(lineWidth: 10,
//                                           lineCap: .round,
//                                           lineJoin: .round,
//                                           miterLimit: 0,
//                                           dash: [],
//                                           dashPhase: moveAround ? 0 : 100)
//                )
//                .foregroundStyle(
//                    .linearGradient(colors: [.red, .blue],
//                                    startPoint: .leading,
//                                    endPoint: .trailing)
//                )
//        } animation: { moveAround in
//                .linear
//                .speed(0.05)
//        }
//}

// 1. Define a struct to hold all the properties you want to animate.
// These should be animatable types (like Double, CGSize, Angle, etc.).
struct ShakeData {
    var offset: Double = 0.0
    var rotation: Angle = .zero
}

struct KeyframeAnimationExample: View {
    @State private var shakes: Int = 0 // Use a trigger to restart the animation

    var body: some View {
        Button("Shake View") {
            shakes += 1
        }
        // 2. Apply the keyframeAnimator modifier to the view you want to animate.
        .keyframeAnimator(initialValue: ShakeData(), trigger: shakes) { content, value in
            // 3. In the content closure, apply view modifiers using the interpolated 'value'.
            content
                .offset(x: value.offset)
                .rotationEffect(value.rotation)
        } keyframes: { _ in
            // 4. In the keyframes closure, define KeyframeTracks for each property.
            KeyframeTrack(\.offset) {
                // Use different keyframe types (CubicKeyframe, SpringKeyframe, LinearKeyframe)
                // to control timing and easing.
                CubicKeyframe(-30, duration: 0.2)
                CubicKeyframe(30, duration: 0.4)
                CubicKeyframe(-20, duration: 0.3)
                CubicKeyframe(20, duration: 0.2)
                CubicKeyframe(0, duration: 0.1)
            }

            KeyframeTrack(\.rotation) {
                // Keyframe tracks run in parallel and can have different durations.
                CubicKeyframe(.degrees(10), duration: 0.3)
                CubicKeyframe(.degrees(-10), duration: 0.4)
                CubicKeyframe(.degrees(5), duration: 0.2)
                CubicKeyframe(.zero, duration: 0.1)
            }
        }
    }
}

// Preview provider for Xcode
#Preview {
    KeyframeAnimationExample()
}
