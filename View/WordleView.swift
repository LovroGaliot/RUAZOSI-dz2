
import SwiftUI

struct WordleView: View {
    @State private var komb: [String] = []
    @State private var unos: String = ""
    @State private var goal: String = "LOPTA"
    @State private var victory: Bool = false

        var body: some View {
            VStack(spacing: 0) {
                ScrollView {
                    VStack(spacing: 12) {
                        ForEach(komb, id: \.self) { komb in
                            WordleRedView(word: komb, goal: goal)
                        }
                        WordleCurRedView(curUnos: $unos)
                    }
                    .padding()
                }

                Divider()
                
                if victory {
                    Text("GAME OVER")
                        .font(.title)
                        .foregroundStyle(.white)
                        .padding(.vertical, 4)
                        .padding(.horizontal, 10)
                        .background(Color.blue)
                        .clipShape(Capsule())
                        .padding(.bottom, 50)
                } else {
                    
                    HStack(spacing: 12) {
                        TextField("Unesi riječ", text: $unos)
                            .textFieldStyle(.roundedBorder)
                            .disabled(victory == true)
                        
                        Button("Pošalji") {
                            
                            if unos.uppercased() == goal {
                                victory = true
                            }
                            
                            komb.append(unos.uppercased())
                            unos = ""
                        }
                        .buttonStyle(.borderedProminent)
                        .disabled(unos.count != 5)
                    }
                    .padding()
                }
            }
        }}
