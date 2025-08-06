import SwiftUI

enum EmojiCategory: String, CaseIterable {
    case 👍🏻, 👌🏻, 🚀
}

let button = UIButton(type: .system)

struct ContentView: View {
    @State var selected: EmojiCategory = .👍🏻
    
    var body: some View {
        NavigationStack {
            VStack {
                Text(selected.rawValue)
                    .font(.system(size: 150))
                
                Picker("Selected Emoji", selection: $selected) {
                    ForEach(EmojiCategory.allCases, id: \.self) {
                        emoji in Text(emoji.rawValue)
                    }
                }
                .pickerStyle(.palette)
                .padding()
                
            }
            .navigationTitle("Simple App")
            .padding()
        }
        
    }
}

#Preview {
    ContentView()
}
