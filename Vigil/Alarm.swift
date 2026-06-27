import Foundation

struct Alarm: Identifiable {
    let id = UUID()

    var time: Date
    var label: String?
    var isEnabled: Bool

    var formattedTime: String {
        time.formatted(date: .omitted, time: .shortened)
    }
}

extension Date {
    static func todayAt(hour: Int, minute: Int) -> Date {
        Calendar.current.date(
            bySettingHour: hour,
            minute: minute,
            second: 0,
            of: Date()
        ) ?? Date()
    }
}
