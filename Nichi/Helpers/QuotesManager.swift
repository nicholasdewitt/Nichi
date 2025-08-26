// MARK: - Helpers/QuotesManager.swift
import Foundation

class QuotesManager {
    static let shared = QuotesManager()
    
    private let inspirationalQuotes = [
        "The secret of getting ahead is getting started. — Mark Twain",
        "What we plant in the soil of contemplation, we shall reap in the harvest of action. — Meister Eckhart",
        "Every moment is a fresh beginning. — T.S. Eliot",
        "Progress, not perfection. — Unknown",
        "Small steps daily lead to big changes yearly. — Unknown",
        "The journey of a thousand miles begins with one step. — Lao Tzu",
        "Yesterday is history, tomorrow is a mystery, today is a gift. — Eleanor Roosevelt",
        "Be yourself; everyone else is already taken. — Oscar Wilde",
        "Life is what happens when you're busy making other plans. — John Lennon",
        "The only way to do great work is to love what you do. — Steve Jobs",
        "In the middle of difficulty lies opportunity. — Albert Einstein",
        "Believe you can and you're halfway there. — Theodore Roosevelt",
        "The best time to plant a tree was 20 years ago. The second best time is now. — Chinese Proverb",
        "Success is not final, failure is not fatal: it is the courage to continue that counts. — Winston Churchill",
        "The only impossible journey is the one you never begin. — Tony Robbins"
    ]
    
    private init() {}
    
    func quote(for date: Date) -> String {
        let dayOfYear = date.dayOfYear
        let index = dayOfYear % inspirationalQuotes.count
        return inspirationalQuotes[index]
    }
    
    func randomQuote() -> String {
        return inspirationalQuotes.randomElement() ?? inspirationalQuotes.first!
    }
}
