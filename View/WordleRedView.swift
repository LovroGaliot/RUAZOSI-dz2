

import SwiftUI

struct WordleRedView: View {
    let word: String
    let goal: String

    var body: some View {
        HStack(spacing: 8) {
            ForEach(0..<5, id: \.self) { index in
                ZStack {
                    Rectangle()
                        .fill(color(at: index))
                        .frame(width: 58, height: 58)
                        .cornerRadius(8)

                    if index < word.count {
                        Text(String(Array(word)[index]))
                            .font(.title2)
                            .bold()
                    }
                    
                }
            }
        }
    }
    
    func color(at index: Int) -> Color {
        let myTry = Array(word)
        let correct = Array(goal)
        
        let cur = myTry[index]
        
        if cur == correct[index] {
            return .green
        } else if correct.contains(cur) {
            return .yellow
        } else {
            return .gray
        }
    }
}
