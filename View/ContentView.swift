
import SwiftUI

struct ContentView: View {

    var body: some View {
        TabView {
            ArticleRowListView()
                .tabItem {
                    Label("Vijesti", systemImage: "newspaper")
                }
            
            WordleView()
                .tabItem {
                    Label("Igra", systemImage: "gamecontroller")
                }
        }
    }
}
#Preview {
    ContentView()
}

