//
//  TableView.swift
//  TimeTables
//
//  Created by Davis Volpe on 12/15/24.
//

import SwiftData
import SwiftUI

struct TableView: View {
    @Binding var path: NavigationPath
    @Environment(\.modelContext) var modelContext
    @Bindable var item: Item
    let colors = ["Red", "Yellow", "Blue", "Green"]
    @State private var showingRenameSheet = false
    
    var body: some View {
        Form {
            if item.content.isEmpty {
                ContentUnavailableView("No Time Items", systemImage: "plus.square.fill.on.square.fill", description: Text("Create your first item by tapping the plus icon."))
            } else {
                ForEach(item.content, id: \.id) { time in
                    NavigationLink(value: time) {
                        VStack(alignment: .leading) {
                            Text(time.name.isEmpty ? "Untitled Time" : time.name)
                                .font(.headline)
                            Text(time.date.formatted())
                                .font(.caption)
                            Text(time.desc)
                                .font(.caption)
                            if time.hours > 0 {
                                Text("^[\(time.hours) hour](inflect: true)")
                                    .font(.caption)
                            }
                            if time.minutes > 0 {
                                Text("^[\(time.minutes) minute](inflect: true)")
                                    .font(.caption)
                            }
                            if time.seconds > 0 {
                                Text("^[\(time.seconds) second](inflect: true)")
                                    .font(.caption)
                            }
                            
                        }
                    }
                }
                .onDelete(perform: removeItems)
                .onMove(perform: moveItems)
            }
        }
        .onChange(of: item){
            item.dateEdited = .now
        }
        .navigationDestination(for: Time.self) { time in
            EditTime(time: time)
        }
        .navigationTitle(item.title)
        .alert("Rename Table", isPresented: $showingRenameSheet){
            TextField("Rename Table", text: $item.title)
        }
        .toolbar {
            ToolbarItem {
                Button("Add Item", systemImage: "plus") {
                    let newItem = Time(id: UUID(), name: "", desc: "", date: .now, dateCreated: .now, dateEdited: .now, seconds: 0, minutes: 0, hours: 0, days: 0)
                    item.content.append(newItem)
                    do {
                        try modelContext.save()
                        print("Item saved successfully.")
                    } catch {
                        print("Failed to save item: \(error.localizedDescription)")
                    }
                    path.append(newItem)
                    print(item.content)
                    print(newItem)
                }
            }
            ToolbarItem{
                Menu("Options", systemImage: "ellipsis.circle"){
                    Menu("Colors", systemImage: "paintbrush.pointed"){
                        Picker("Color", selection: $item.color){
                            ForEach(colors, id: \.self){ color in
                                Text(color)
                            }
                        }
                    }
                    Button("Rename Table", systemImage: "pencil"){
                        showingRenameSheet = true
                    }
                    Text("Total Hours: \(item.totalHours)")
                }
            }
            
        }
        
    }
    func removeItems(at offsets: IndexSet) {
        for index in offsets {
            item.content.remove(at: index)
        }
        try? modelContext.save()
    }
    func moveItems(from source: IndexSet, to destination: Int) {
        item.content.move(fromOffsets: source, toOffset: destination)
        try? modelContext.save()
    }
}

#Preview {
    do {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: Item.self, configurations: config)
        let item = Item(id: UUID(),title: "Tree", details: "Tree", dateCreated: Date(), dateEdited: Date(), color: "Yellow", content: [Time]())
        return TableView(path: .constant(NavigationPath()), item: item)
            .modelContainer(container)
    } catch {
        return Text("Failed to create container: \(error.localizedDescription)")
    }
}
