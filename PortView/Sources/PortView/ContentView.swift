import SwiftUI

struct ContentView: View {
    @State private var isAnimating = false
    
    var body: some View {
        VStack(spacing: 20) {
            Text("PortView")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("macOS Port")
                .font(.title2)
                .foregroundColor(.secondary)
            
            Circle()
                .fill(
                    LinearGradient(
                        colors: [.blue, .purple],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 100, height: 100)
                .scaleEffect(isAnimating ? 1.1 : 1.0)
                .opacity(isAnimating ? 1.0 : 0.7)
                .animation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true), value: isAnimating)
        }
        .padding(40)
        .frame(minWidth: 400, minHeight: 300)
        .onAppear {
            isAnimating = true
        }
    }
}

#Preview {
    ContentView()
}
