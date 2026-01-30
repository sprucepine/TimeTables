//
//  TableHomepageCard.swift
//  TimeTables
//
//  Created by Davis Volpe on 2/15/25.
//

import SwiftUI

struct TableHomepageCard: View {
    var title: String
    var dateEdited: Date
    var color: String
    
    var body: some View {
        HStack(spacing: 12){
            if color == "Yellow"{
                IconTableView(outlineColor: .yellow, backgroundColor: AnyShapeStyle(Color.yellow.opacity(0.2).gradient))
            } else if color == "Green" {
                IconTableView(outlineColor: .green, backgroundColor: AnyShapeStyle(Color.green.opacity(0.2).gradient))

            } else if color == "Blue" {
                IconTableView(outlineColor: .blue, backgroundColor: AnyShapeStyle(Color.blue.opacity(0.2).gradient))

            } else {
                IconTableView(outlineColor: .red, backgroundColor: AnyShapeStyle(Color.red.opacity(0.2).gradient))

            }
            VStack(alignment: .leading){
                Text(title)
                    .font(.headline)
                Label("Last Edited: \(dateEdited.formatted())", systemImage: "clock")
                    .labelStyle(CustomLabel(spacing: 4))
                    .font(.caption)
                    .imageScale(.small)
            }
        }
    }
}

#Preview {
    Form{
        TableHomepageCard(title: "My Card", dateEdited: Date(), color: "Yellow")
    }
}
