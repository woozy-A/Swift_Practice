import SwiftUI

struct ContentView: View {
    
    
    @State var isSparkled: Bool = false
    
    var body: some View {
        // ZStack을 다른 Stack으로 바꿔보세요.
       
        ZStack {
            LinearGradient(gradient: Gradient(colors: [.pink, .purple, .pink, .brown, .gray, .blue, .purple]), startPoint: .topLeading, endPoint : .bottomTrailing)
            
          
            VStack {
                Text("고양이가 나타났다!")
                    .font(.largeTitle)
                    .fontWeight(Font.Weight.black)
                    .fontWidth(.condensed)
                    .foregroundStyle(.white)
                    .shadow(color: .white, radius: 10)
                
                Image("cat")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100)
                    .scaleEffect(isSparkled ? 1.0 : 2.0)
                    .opacity(isSparkled ? 1.0 : 0.1)
                    .animation(.easeInOut(duration: 1).repeatCount(3),value: isSparkled)
    
                
                Image("cat")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 300)
                    .scaleEffect(isSparkled ? 2.0 : 1.0)
                    .animation(.bouncy, value: isSparkled)
                
                Button {
                    // 누르면 여기!
                    isSparkled.toggle()
                    
                } label: {
                    Text("건드리기")
                        .font(.largeTitle)
                        .frame(width: 200, height: 10)
                        .foregroundStyle(.black)
                        .padding()
                    
                    
                }
                .buttonStyle(.glass)
                .tint(.red)
        
            }
            
              
                
            }

            
      
    }
}
#Preview {
    ContentView()
}
