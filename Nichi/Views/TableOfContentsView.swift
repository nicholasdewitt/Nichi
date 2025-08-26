// MARK: - Views/TableOfContentsView.swift
import SwiftUI

struct TableOfContentsView: View {
    @ObservedObject var journalViewModel: JournalViewModel
    @StateObject private var tocViewModel = TableOfContentsViewModel()
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // Aged paper background
                LinearGradient(
                    colors: [Color(red: 0.98, green: 0.96, blue: 0.92), Color(red: 0.95, green: 0.92, blue: 0.85)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Header
                    TableOfContentsHeader()
                        .padding(.top, 60)
                        .padding(.horizontal, 40)
                    
                    ScrollView {
                        LazyVStack(spacing: 20) {
                            ForEach(tocViewModel.availableMonths, id: \.self) { month in
                                MonthSectionView(
                                    month: month,
                                    tocViewModel: tocViewModel,
                                    onDateSelected: { date in
                                        journalViewModel.goToDate(date)
                                    }
                                )
                            }
                        }
                        .padding(.horizontal, 40)
                        .padding(.vertical, 30)
                    }
                    
                    // Navigation footer
                    HStack {
                        Button("Today") {
                            journalViewModel.goToToday()
                        }
                        .foregroundColor(.brown)
                        .font(.system(size: 16, weight: .medium))
                        
                        Spacer()
                        
                        Button("Close") {
                            journalViewModel.hideTableOfContents()
                        }
                        .foregroundColor(.brown)
                        .font(.system(size: 16, weight: .medium))
                    }
                    .padding(.horizontal, 40)
                    .padding(.bottom, 40)
                }
            }
        }
        .onAppear {
            tocViewModel.refreshEntries()
        }
    }
}
