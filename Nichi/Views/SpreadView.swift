import SwiftUI

struct SpreadView: View {
    @ObservedObject var journalViewModel: JournalViewModel
    @ObservedObject var canvasViewModel: CanvasViewModel
    @GestureState private var dragOffset = CGSize.zero
    @State private var spreadOffset: CGFloat = 0
    
    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .topLeading) {
                LinearGradient(
                    colors: [Color.brown.opacity(0.3), Color.brown.opacity(0.1)],
                    startPoint: .leading,
                    endPoint: .trailing
                )
                .ignoresSafeArea()
                
                HStack(spacing: 0) {
                    DayPageView(
                        pageData: journalViewModel.currentPageData,
                        canvasViewModel: canvasViewModel,
                        isLeftPage: true
                    )
                    .frame(width: geometry.size.width / 2)
                    
                    Rectangle()
                        .fill(Color.black.opacity(0.2))
                        .frame(width: 4)
                    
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
                //.padding(.horizontal, 20)
                //.padding(.vertical, 40)
                
                // Toolbar buttons in top-left
                toolbarButtons
                    .padding(.top, 10)
                    .padding(.leading, 20)
            }
        }
    }
    
    private func handleSpreadTurn(translation: CGSize, geometry: GeometryProxy) {
        let threshold: CGFloat = geometry.size.width * 0.2
        
        if translation.width > threshold {
            journalViewModel.previousDay()
            journalViewModel.previousDay()
            animateSpreadTurn(direction: 1, geometry: geometry)
        } else if translation.width < -threshold {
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
    
    // MARK: - Toolbar Buttons
    private var toolbarButtons: some View {
        HStack(spacing: 16) {
            Button(action: journalViewModel.previousDay) {
                Image(systemName: "chevron.left")
            }
            Button(action: journalViewModel.showTableOfContents) {
                Image(systemName: "book.closed")
            }
            Button(action: journalViewModel.goToToday) {
                Image(systemName: "calendar")
            }
            Button(action: canvasViewModel.selectPencil) {
                Image(systemName: "pencil")
            }
            Button(action: canvasViewModel.selectPen) {
                Image(systemName: "pencil.tip")
            }
            Button(action: canvasViewModel.selectMarker) {
                Image(systemName: "highlighter")
            }
            Button(action: canvasViewModel.clearCanvas) {
                Image(systemName: "trash")
            }
            Button(action: journalViewModel.nextDay) {
                Image(systemName: "chevron.right")
            }
        }
        .foregroundColor(.sepia)
        .font(.system(size: 16, weight: .medium))
    }
}
