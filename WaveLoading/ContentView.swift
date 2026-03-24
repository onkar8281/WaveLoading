import SwiftUI

struct ContentView: View {
    
    @State private var animate = false
    
    let colors: [Color] = [.blue, .purple, .pink, .orange, .green]
    
    var body: some View {
        VStack {
            
            Spacer()
            
            HStack(spacing: 8) {
                ForEach(0..<5) { index in
                    RoundedRectangle(cornerRadius: 5)
                        .fill(
                            LinearGradient(
                                colors: [colors[index], colors[index].opacity(0.5)],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .frame(width: 12, height: animate ? 70 : 20)
                        .animation(
                            Animation.easeInOut(duration: 0.6)
                                .repeatForever(autoreverses: true)
                                .delay(Double(index) * 0.1),
                            value: animate
                        )
                }
            }
            
            Spacer()
            
            Text("Loading...")
                .font(.headline)
                .foregroundColor(.gray)
            Text("Created by ONKAR VAIDYA")
                .font(.headline)
                .foregroundColor(.blue)
        }
        .onAppear {
            animate = true
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
