import SwiftUI

struct SpreadView: View {
    @ObservedObject var journalViewModel: JournalViewModel
    @ObservedObject var canvasViewModel: CanvasViewModel
    @GestureState private var dragOffset = CGSize.zero
    @State private var spreadOffset: CGFloat = 0
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // Book spine/binding background
                LinearGradient(
                    colors: [Color.brown.opacity(0.3), Color.brown.opacity(0.1)],
                    startPoint: .leading,
                    endPoint: .trailing
                )
                .ignoresSafeArea()
                
                HStack(spacing: 0) {
                    // Left page (current day)
                    DayPageView(
                        pageData: journalViewModel.currentPageData,
                        canvasViewModel: canvasViewModel,
                        isLeftPage: true
                    )
                    .frame(width: geometry.size.width / 2)
                    
                    // Binding/spine
                    Rectangle()
                        .fill(Color.black.opacity(0.2))
                        .frame(width: 4)
                    
                    // Right page (next day)
                    DayPageView(
                        pageData: journalViewModel.nextPageData,
                        canvasViewModel: canvasViewModel,
                        isLeftPage: false
                    )
                    .frame(width: geometry.size.width / 2)
                }
                .offset(x: spreadOffset + dragOffset.width)
                .gesture(
                    DragGesture()
                        .updating($dragOffset) { value, state, _ in
                            state = value.translation
                        }
                        .onEnded { value in
                            handleSpreadTurn(translation: value.translation, geometry: geometry)
                        }
                )
                .animation(.spring(response: 0.6, dampingFraction: 0.8), value: spreadOffset)
                .padding(.horizontal, 20)
                .padding(.vertical, 40)
            }
        }
    }
    
    private func handleSpreadTurn(translation: CGSize, geometry: GeometryProxy) {
        let threshold: CGFloat = geometry.size.width * 0.2
        
        if translation.width > threshold {
            // Swipe right - go back two days (previous spread)
            journalViewModel.previousDay()
            journalViewModel.previousDay()
            animateSpreadTurn(direction: 1, geometry: geometry)
        } else if translation.width < -threshold {
            // Swipe left - go forward two days (next spread)
            journalViewModel.nextDay()
            journalViewModel.nextDay()
            animateSpreadTurn(direction: -1, geometry: geometry)
        }
    }
    
    private func animateSpreadTurn(direction: CGFloat, geometry: GeometryProxy) {
        withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
            spreadOffset = direction * geometry.size.width
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            spreadOffset = 0
        }
    }
}
