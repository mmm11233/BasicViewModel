import SwiftUI
import Combine

// MARK: - ViewModel
class ButtonViewModel: ObservableObject {
    let buttonPressed = PassthroughSubject<Void, Never>()
    
    private var cancellables = Set<AnyCancellable>()
    private(set) var pressCount = 0
    
    init() {
        buttonPressed
            .sink { [weak self] in
                guard let self = self else { return }
                self.pressCount += 1
                print("Button pressed \(self.pressCount) times")
            }
            .store(in: &cancellables)
    }
}

// MARK: - View
struct ContentView: View {
    @StateObject private var viewModel = ButtonViewModel()
    
    var body: some View {
        VStack(spacing: 20) {
            Button("Press on the button") {
                viewModel.buttonPressed.send()
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
