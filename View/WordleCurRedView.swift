
import SwiftUI

struct WordleCurRedView: View {
    @Binding var curUnos: String
    
    var body: some View {
        HStack(spacing: 8) {
            ForEach(0..<5, id: \.self) { index in
                ZStack {
                    Rectangle()
                        .fill(Color.cyan)
                        .frame(width: 58, height: 58)
                        .cornerRadius(8)

                    if index < curUnos.count {
                        Text(String(Array(curUnos.uppercased())[index]))
                            .font(.title2)
                            .bold()
                    }
                }
                .onTapGesture {
                    delete(at: index)
                }
            }
        }
    }
    
    func delete(at index: Int) {
        
        if index < curUnos.count {
            
            let str = curUnos.index(curUnos.startIndex, offsetBy: index)
            curUnos.remove(at: str)
        }
    }
}
