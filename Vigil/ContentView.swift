import SwiftUI

struct ContentView: View {
    @State private var alarms = [
        Alarm(
            time: Date.todayAt(hour: 7, minute: 0),
            label: "Wake Up",
            isEnabled: true
        ),

        Alarm(
            time: Date.todayAt(hour: 6, minute: 30),
            label: "Gym",
            isEnabled: false
        ),

        Alarm(
            time: Date.todayAt(hour: 9, minute: 15),
            label: nil,
            isEnabled: true
        )
    ]
    var body: some View {
        NavigationStack {
            List {
                ForEach($alarms) { $alarm in
                    AlarmRow(alarm: $alarm)
                }
            }
            .navigationTitle("Alarm")
        }
        .preferredColorScheme(.dark)
    }
}

#Preview {
    ContentView()
}
