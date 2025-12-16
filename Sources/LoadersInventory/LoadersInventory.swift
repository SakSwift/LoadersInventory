// The Swift Programming Language
// https://docs.swift.org/swift-book


import SwiftUI

public struct LinearLoader: View {
    
    @State var show = false
    
    public var body: some View {
        if show {
            ProgressView()
                .tint(.yellow)
                .progressViewStyle(.linear)
        }
    }
}
