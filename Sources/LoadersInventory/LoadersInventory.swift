// The Swift Programming Language
// https://docs.swift.org/swift-book


import SwiftUI

public struct LinearLoader: View {
    
    let title: String
    let total: CGFloat
    @State var progressSoFar = 0.0
    
    public init(title: String, total: CGFloat, progressSoFar: Double = 0.0) {
        self.title = title
        self.total = total
        self.progressSoFar = progressSoFar
    }
    
    public var body: some View {
        ProgressView(title, value: progressSoFar, total: total)
                .tint(.yellow)
                .progressViewStyle(.linear)
    }
}
