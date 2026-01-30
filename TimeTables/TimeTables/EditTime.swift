//
//  EditTime.swift
//  TimeTables
//
//  Created by Davis Volpe on 12/19/24.
//

import SwiftData
import SwiftUI

struct EditTime: View {
    @Bindable var time: Time
    var shareText: String {
        let hoursText = time.hours == 0 ? "" : "\(time.hours) \(time.hours == 1 ? "hour" : "hours")"
        
        return """
        
        \(time.name)\
        \(time.desc.isEmpty ? "" : "\n\(time.desc)")\
        \(hoursText)
        \(time.minutes == 0 ? "" : "\n ^[\(time.minutes) minute](inflect:true)")\
        \(time.seconds == 0 ? "" : "\n ^[\(time.seconds) second](inflect:true)")
        """
    }

    var body: some View {
        Form{
            Text(shareText)
            Section("Description"){
                HStack{
                    Label("Title:", systemImage: "textformat")
                        .labelStyle(.titleAndIcon)
                    TextField("Name", text: $time.name)
                }
                HStack{
                    Label("Description:", systemImage: "text.alignright")
                        .labelStyle(.titleAndIcon)
                    TextField("Description", text: $time.desc)
                }
                VStack(alignment: .leading){
                    Label("Date:", systemImage: "calendar")
                        .labelStyle(.titleAndIcon)
                    DatePicker("Date", selection: $time.date)
                        .datePickerStyle(.graphical)
                }
            }
            Section("Time"){
                HStack{
                    Label("Minutes:", systemImage: "timer")
                        .labelStyle(.titleAndIcon)
                    TextField("Minutes", value: $time.minutes, format: .number)
                }
                HStack{
                    Label("Hours:", systemImage: "clock")
                        .labelStyle(.titleAndIcon)
                    TextField("Hours", value: $time.hours, format: .number)
                }
                HStack {
                    Label("Days:", systemImage: "calendar")
                        .labelStyle(.titleAndIcon)
                    TextField("Days", value: $time.days, format: .number)

                }
            }
        }
        .onChange(of: time){
            time.dateEdited = .now
        }
        .navigationTitle(time.name.isEmpty ? "Untitled Time" : time.name)
        .toolbar{
            ShareLink(item: shareText, subject: Text(time.name), preview: SharePreview(time.name))
        }
        
    }
}

#Preview {
    do {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: Time.self, configurations: config)
        let time = Time(id: UUID(), name: "", desc: "", date: .now, dateCreated: .now, dateEdited: .now, seconds: 0, minutes: 0, hours: 0, days: 0)
        return EditTime(time: time)
            .modelContainer(container)
    } catch {
        return Text("Failed to create container: \(error.localizedDescription)")
    }
}
