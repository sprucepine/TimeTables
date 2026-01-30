//
//  ContentViewListView.swift
//  TimeTables
//
//  Created by Davis Volpe on 12/15/24.
//

import SwiftData
import SwiftUI

struct ContentViewListView: View {
    @Environment(\.modelContext) var modelContext
    @Query var items: [Item]
    @Binding var path: NavigationPath
    var body: some View {
        Form{
            if items.isEmpty {
                ContentUnavailableView("No Tables", systemImage: "plus.square.fill.on.square.fill", description: Text("Create your first table by tapping the plus icon."))
            } else {
                ForEach(items, id: \.id) {item in
                    NavigationLink(value: item){
                        TableHomepageCard(title: item.title, dateEdited: item.dateEdited, color: item.color)
                    }
                    
                }
      
            }


        }
        .navigationDestination(for: Item.self) { item in
            TableView(path: $path, item: item)
        }
    }
    init(sortOrder: [SortDescriptor<Item>], path: Binding<NavigationPath>){
        _items = Query(sort: sortOrder)
        self._path = path
    }

}

#Preview {
    ContentViewListView(sortOrder: [SortDescriptor(\Item.title)], path: .constant(NavigationPath()))
}
