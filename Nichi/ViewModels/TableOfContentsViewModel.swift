// MARK: - ViewModels/TableOfContentsViewModel.swift
import Foundation
import SwiftUI

class TableOfContentsViewModel: ObservableObject {
    @Published var selectedMonth: Date = Date()
    @Published var selectedYear: Int = Calendar.current.component(.year, from: Date())
    @Published var availableMonths: [Date] = []
    @Published var entriesExistForDates: Set<Date> = []
    
    init() {
        generateAvailableMonths()
        loadExistingEntries()
    }
    
    private func generateAvailableMonths() {
        let calendar = Calendar.current
        let currentYear = calendar.component(.year, from: Date())
        
        for month in 1...12 {
            if let date = calendar.date(from: DateComponents(year: currentYear, month: month, day: 1)) {
                availableMonths.append(date)
            }
        }
    }
    
    private func loadExistingEntries() {
        let existingDates = PersistenceManager.shared.getAllEntryDates()
        entriesExistForDates = Set(existingDates.map { Calendar.current.startOfDay(for: $0) })
    }
    
    func hasEntry(for date: Date) -> Bool {
        let startOfDay = Calendar.current.startOfDay(for: date)
        return entriesExistForDates.contains(startOfDay) || PersistenceManager.shared.hasEntry(for: date)
    }
    
    func refreshEntries() {
        loadExistingEntries()
    }
}

// MARK: - UI Component Views
import SwiftUI

// MARK: DayHeaderView
struct DayHeaderView: View {
    let entry: JournalEntry?
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    // Day number
                    Text("\(Calendar.current.component(.day, from: entry?.date ?? Date()))")
                        .font(.system(size: 48, weight: .light, design: .serif))
                        .foregroundColor(.inkBlack)
                    
                    VStack(alignment: .leading, spacing: 2) {
                        Text(entry?.metadata.dayOfWeek ?? "")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.secondary)
                        
                        Text(entry?.metadata.monthName ?? "")
                            .font(.system(size: 12, weight: .regular))
                            .foregroundColor(.secondary)
                    }
                    
                    Spacer()
                }
                
                HStack(spacing: 12) {
                    Text("Week \(entry?.metadata.weekNumber ?? 1)")
                        .font(.system(size: 10, weight: .medium))
                        .foregroundColor(.secondary)
                    
                    Text(entry?.metadata.moonPhase.rawValue ?? "🌑")
                        .font(.system(size: 12))
                    
                    Text("Day \(entry?.metadata.dayNumber ?? 1)/365")
                        .font(.system(size: 10, weight: .medium))
                        .foregroundColor(.secondary)
                }
            }
            
            Spacer()
            
            // Checkbox area
            VStack(alignment: .trailing, spacing: 8) {
                ForEach(0..<5) { index in
                    HStack {
                        Text("□")
                            .font(.system(size: 12, weight: .light))
                            .foregroundColor(.secondary)
                        Rectangle()
                            .fill(Color.clear)
                            .frame(height: 1)
                            .overlay(
                                Rectangle()
                                    .fill(Color.secondary.opacity(0.3))
                                    .frame(height: 0.5)
                            )
                            .frame(width: 80)
                    }
                }
            }
        }
    }
}

// MARK: DayFooterView
struct DayFooterView: View {
    let entry: JournalEntry?
    
    var body: some View {
        HStack(alignment: .bottom) {
            VStack(alignment: .leading, spacing: 8) {
                Rectangle()
                    .fill(Color.secondary.opacity(0.3))
                    .frame(height: 0.5)
                
                Text(entry?.metadata.quote ?? "")
                    //.font(.system(size: 11, style: .italic))
                    .foregroundColor(.secondary)
                    .lineLimit(2)
            }
            
            Spacer()
            
            // Mini calendar
            MiniCalendarView(currentDate: entry?.date ?? Date())
                .frame(width: 120, height: 80)
        }
    }
}

// MARK: TimeColumnView
struct TimeColumnView: View {
    private let hours = Array(0...23)
    
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ForEach(hours, id: \.self) { hour in
                VStack(spacing: 0) {
                    HStack {
                        Text(String(format: "%02d", hour))
                            .font(.system(size: 9, weight: .light))
                            .foregroundColor(.secondary)
                        
                        Spacer()
                    }
                    .frame(height: 24)
                    
                    // Half-hour mark
                    HStack {
                        Text("30")
                            .font(.system(size: 8, weight: .light))
                            .foregroundColor(.secondary.opacity(0.6))
                            .padding(.leading, 8)
                        
                        Spacer()
                    }
                    .frame(height: 24)
                }
            }
        }
        .padding(.vertical, 8)
    }
}

// MARK: GridPatternView
struct GridPatternView: View {
    let gridSize: CGFloat = 20
    
    var body: some View {
        Canvas { context, size in
            let horizontalLines = Int(size.height / gridSize)
            let verticalLines = Int(size.width / gridSize)
            
            context.stroke(
                Path { path in
                    // Horizontal lines
                    for i in 0...horizontalLines {
                        let y = CGFloat(i) * gridSize
                        path.move(to: CGPoint(x: 0, y: y))
                        path.addLine(to: CGPoint(x: size.width, y: y))
                    }
                    
                    // Vertical lines
                    for i in 0...verticalLines {
                        let x = CGFloat(i) * gridSize
                        path.move(to: CGPoint(x: x, y: 0))
                        path.addLine(to: CGPoint(x: x, y: size.height))
                    }
                },
                with: .color(.secondary.opacity(0.2)),
                style: StrokeStyle(lineWidth: 0.5, lineCap: .round, dash: [2, 2])
            )
        }
    }
}

// MARK: MiniCalendarView
struct MiniCalendarView: View {
    let currentDate: Date
    
    var body: some View {
        let calendar = Calendar.current
        let month = calendar.component(.month, from: currentDate)
        let year = calendar.component(.year, from: currentDate)
        let today = calendar.component(.day, from: currentDate)
        
        let firstDayOfMonth = calendar.date(from: DateComponents(year: year, month: month, day: 1))!
        let range = calendar.range(of: .day, in: .month, for: firstDayOfMonth)!
        let firstWeekday = calendar.component(.weekday, from: firstDayOfMonth)
        
        let monthName = DateFormatter().monthSymbols[month - 1]
        
        VStack(spacing: 2) {
            Text("\(monthName) \(year)")
                .font(.system(size: 8, weight: .semibold))
                .foregroundColor(.secondary)
            
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 1), count: 7), spacing: 1) {
                // Day labels
                ForEach(["S", "M", "T", "W", "T", "F", "S"], id: \.self) { day in
                    Text(day)
                        .font(.system(size: 6, weight: .medium))
                        .foregroundColor(.secondary)
                        .frame(width: 12, height: 8)
                }
                
                // Empty cells for days before month starts
                ForEach(0..<firstWeekday-1, id: \.self) { _ in
                    Text("")
                        .frame(width: 12, height: 8)
                }
                
                // Days of the month
                ForEach(1...range.count, id: \.self) { day in
                    Text("\(day)")
                        .font(.system(size: 6, weight: day == today ? .bold : .regular))
                        .foregroundColor(day == today ? .accentColor : .secondary)
                        .frame(width: 12, height: 8)
                        .background(
                            Circle()
                                .fill(day == today ? Color.accentColor.opacity(0.2) : Color.clear)
                                .frame(width: 10, height: 10)
                        )
                }
            }
        }
        .padding(4)
        .background(Color.gray.opacity(0.1))
        .cornerRadius(4)
    }
}

// MARK: Table of Contents Components
struct TableOfContentsHeader: View {
    var body: some View {
        VStack(spacing: 12) {
            Text("Table of Contents")
                .font(.system(size: 32, weight: .light, design: .serif))
                .foregroundColor(.brown.opacity(0.8))
            
            Rectangle()
                .fill(Color.brown.opacity(0.3))
                .frame(height: 1)
                .frame(maxWidth: 200)
            
            Text("Nichi Daily Planner")
                .font(.system(size: 14, weight: .medium, design: .serif))
                .foregroundColor(.brown.opacity(0.6))
        }
    }
}

struct MonthSectionView: View {
    let month: Date
    @ObservedObject var tocViewModel: TableOfContentsViewModel
    let onDateSelected: (Date) -> Void
    
    private var monthName: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM yyyy"
        return formatter.string(from: month)
    }
    
    private var daysInMonth: [Date] {
        let calendar = Calendar.current
        let range = calendar.range(of: .day, in: .month, for: month)!
        return range.compactMap { day in
            calendar.date(from: DateComponents(
                year: calendar.component(.year, from: month),
                month: calendar.component(.month, from: month),
                day: day
            ))
        }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text(monthName)
                    .font(.system(size: 20, weight: .medium, design: .serif))
                    .foregroundColor(.brown.opacity(0.8))
                
                Spacer()
                
                Text("\(daysWithEntries)/\(daysInMonth.count)")
                    .font(.system(size: 12, weight: .medium))
                    .foregroundColor(.brown.opacity(0.5))
            }
            
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 8), count: 7), spacing: 8) {
                // Day labels
                ForEach(["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"], id: \.self) { day in
                    Text(day)
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundColor(.brown.opacity(0.6))
                        .frame(height: 30)
                }
                
                // Empty cells for days before month starts
                let firstWeekday = Calendar.current.component(.weekday, from: daysInMonth.first!)
                ForEach(0..<firstWeekday-1, id: \.self) { _ in
                    Rectangle()
                        .fill(Color.clear)
                        .frame(height: 30)
                }
                
                // Days of the month
                ForEach(daysInMonth, id: \.self) { date in
                    DayButtonView(
                        date: date,
                        hasEntry: tocViewModel.hasEntry(for: date),
                        onTap: { onDateSelected(date) }
                    )
                }
            }
            
            Rectangle()
                .fill(Color.brown.opacity(0.2))
                .frame(height: 0.5)
        }
        .padding(.vertical, 8)
    }
    
    private var daysWithEntries: Int {
        daysInMonth.filter { tocViewModel.hasEntry(for: $0) }.count
    }
}

struct DayButtonView: View {
    let date: Date
    let hasEntry: Bool
    let onTap: () -> Void
    
    private var dayNumber: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "d"
        return formatter.string(from: date)
    }
    
    private var isToday: Bool {
        Calendar.current.isDate(date, inSameDayAs: Date())
    }
    
    var body: some View {
        Button(action: onTap) {
            ZStack {
                RoundedRectangle(cornerRadius: 6)
                    .fill(backgroundColor)
                    .frame(height: 30)
                
                Text(dayNumber)
                    .font(.system(size: 14, weight: isToday ? .bold : .medium))
                    .foregroundColor(textColor)
                
                if hasEntry {
                    VStack {
                        Spacer()
                        HStack {
                            Spacer()
                            Circle()
                                .fill(Color.brown.opacity(0.6))
                                .frame(width: 4, height: 4)
                        }
                    }
                    .padding(4)
                }
            }
        }
        .buttonStyle(PlainButtonStyle())
    }
    
    private var backgroundColor: Color {
        if isToday {
            return Color.brown.opacity(0.3)
        } else if hasEntry {
            return Color.brown.opacity(0.1)
        } else {
            return Color.clear
        }
    }
    
    private var textColor: Color {
        if isToday {
            return .brown
        } else if hasEntry {
            return .brown.opacity(0.8)
        } else {
            return .brown.opacity(0.5)
        }
    }
}

// MARK: - Color Extensions
extension Color {
    static let paperBackground = Color(red: 0.98, green: 0.96, blue: 0.92)
    static let inkBlack = Color(red: 0.2, green: 0.2, blue: 0.2)
    static let sepia = Color(red: 0.55, green: 0.45, blue: 0.35)
}
