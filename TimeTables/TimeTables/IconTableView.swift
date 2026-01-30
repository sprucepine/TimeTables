//
//  IconTableView.swift
//  TimeTables
//
//  Created by Davis Volpe on 2/5/25.
//

import SwiftUI

struct IconTableView: View {
    var outlineColor: Color
    var backgroundColor: AnyShapeStyle
    
    var body: some View {
        Image(systemName: "tablecells")
            .resizable()
            .scaledToFit()
            .frame(width: 25, height: 25)
            .foregroundColor(outlineColor) // Icon color
        
            .padding(8)
            .background(backgroundColor)
            .clipShape(.rect(cornerRadius: 8))
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color.green, lineWidth: 1)
            )
    }
}

#Preview {
    IconTableView(outlineColor: Color.green, backgroundColor: AnyShapeStyle(Color.green.opacity(0.2).gradient))
}
