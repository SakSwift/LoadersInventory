// The Swift Programming Language
// https://docs.swift.org/swift-book


import SwiftUI

public struct LinearLoader: View {
    
    public init() { }
    
    public var body: some View {
            ProgressView()
                .tint(.yellow)
                .progressViewStyle(.linear)
    }
}
