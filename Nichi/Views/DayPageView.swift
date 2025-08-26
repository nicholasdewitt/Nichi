// MARK: - Views/DayPageView.swift
import SwiftUI
import PencilKit

struct DayPageView: View {
    @ObservedObject var pageData: PageData
    @ObservedObject var canvasViewModel: CanvasViewModel
    let isLeftPage: Bool // For spread view positioning
    
    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .topLeading) {
                // Paper background
                Color.paperBackground
                    .overlay(
                        GridPatternView()
                            .opacity(0.3)
                    )
                
                VStack(spacing: 0) {
                    // Header with date info
                    DayHeaderView(entry: pageData.entry)
                        .padding(.horizontal, 16)
                        .padding(.top, 20)
                    
                    // Main canvas area
                    ZStack {
                        // Time column on the left
                        HStack {
                            TimeColumnView()
                                .frame(width: 60)
                            
                            Spacer()
                        }
                        
                        // Drawing canvas
                        CanvasView(drawing: $pageData.drawing, canvasViewModel: canvasViewModel)
                            .padding(.leading, 70) // Space for time column
                    }
                    
                    
                    
                    .frame(maxHeight: .infinity)
                    
                    // Footer with quote and mini calendar
                    DayFooterView(entry: pageData.entry)
                        .padding(.horizontal, 16)
                        .padding(.bottom, 20)
                }
                
                // Page binding/margin indicator
                if isLeftPage {
                    Rectangle()
                        .fill(Color.black.opacity(0.1))
                        .frame(width: 2)
                        .offset(x: geometry.size.width - 40)
                } else {
                    Rectangle()
                        .fill(Color.black.opacity(0.1))
                        .frame(width: 2)
                        .offset(x: 40)
                }
            }
            .background(Color.paperBackground)
            .cornerRadius(isLeftPage ? 0 : 8)
            .shadow(color: .black.opacity(0.1), radius: 4, x: isLeftPage ? -2 : 2, y: 2)
        }
    }
}
