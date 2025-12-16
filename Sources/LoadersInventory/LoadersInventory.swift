// The Swift Programming Language
// https://docs.swift.org/swift-book


import SwiftUI

public struct LinearLoader: View {
    
    @State public var show = false
    
    public init() { }
    
    public var body: some View {
        if show {
            ProgressView()
                .tint(.yellow)
                .progressViewStyle(.linear)
        }
    }
}
