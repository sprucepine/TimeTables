//
//  ContentView.swift
//  TimeTables
//
//  Created by Davis Volpe on 12/15/24.
//

import SwiftData
import SwiftUI

struct ContentView: View {
    @Environment(\.modelContext) var modelContext
    @Query var items: [Item]
    @State private var sortOrder = [
        SortDescriptor(\Item.dateCreated, order: .reverse),
        SortDescriptor(\Item.title)
    ]
    @State private var path = NavigationPath()
    var body: some View {
        NavigationStack(path: $path){
            ContentViewListView(sortOrder: sortOrder, path: $path)
                .navigationTitle("My Tables")
                .toolbar{
                    ToolbarItem {
                        Button("New Item", systemImage: "square.and.pencil"){
                            let newItem = Item(id: UUID(), title: "Untitled Title", details: "", dateCreated: .now, dateEdited: .now, color: "Yellow", content: [Time]())
                            
                            modelContext.insert(newItem) // Add the new item to the model context
                            path.append(newItem)
                            do {
                                   try modelContext.save()
                                   print("Item saved successfully.")
                               } catch {
                                   print("Failed to save item: \(error.localizedDescription)")
                               }
                            print("New item created: \(newItem)")
                            print("Items array: \(items)")
                        }
                    }
                    ToolbarItem{
                        Menu("Sort", systemImage: "arrow.up.arrow.down"){
                            
                            Picker("Sort", selection: $sortOrder){
                                Text("Sort by Date Created (new to old)")
                                    .tag([
                                        SortDescriptor(\Item.dateCreated, order: .reverse),
                                        SortDescriptor(\Item.title)
                                    ])
                                Text("Sort by Date Created (old to new)")
                                    .tag([
                                        SortDescriptor(\Item.dateCreated),
                                        SortDescriptor(\Item.title)
                                    ])
                                
                                Text("Sort by Title (A-Z)")
                                    .tag([
                                        SortDescriptor(\Item.title),
                                        SortDescriptor(\Item.dateCreated)
                                    ])
                                Text("Sort by Title (Z-A)")
                                    .tag([
                                        SortDescriptor(\Item.title, order: .reverse),
                                        SortDescriptor(\Item.dateCreated)
                                    ])
                            }
                        }
                    }
                }


        }
    }
}

#Preview {
    ContentView()
}
