import SwiftUI

struct AlarmRow: View {

    @Binding var alarm: Alarm

    var body: some View {

        HStack {

            VStack(alignment: .leading, spacing: 4) {
                Text(alarm.formattedTime)
                    .font(.system(size: 42, weight: .light))

                if let label = alarm.label {
                    Text(label)
                        .foregroundStyle(.secondary)
                }
            }
            
            Spacer()

            Toggle("", isOn: $alarm.isEnabled)
                .labelsHidden()

        }
        .padding(.vertical, 8)
    }
}

#Preview {
    @Previewable @State var alarm = Alarm(
        time: Date(),
        label: "Preview Alarm",
        isEnabled: true
    )
    AlarmRow(alarm: $alarm)
}
