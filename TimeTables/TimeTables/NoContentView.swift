//
//  NoContentView.swift
//  TimeDocs
//
//  Created by Davis Volpe on 11/6/24.
//

import SwiftUI

struct NoContentView: View {
    var title: String
    var subTitle: String?
    var body: some View {
        VStack(alignment: .center, spacing: 5){
            VStack(alignment: .center, spacing: 5){
                Image(systemName: "tablecells")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .foregroundColor(Color.white)
                    .frame(width:40, height:40)
                    .padding(10)
                    .background(.accent)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                Text(title)
                    .font(.title2)
                    .bold()
            }
            if (subTitle != nil) {
                VStack(alignment: .center){
                    Text(subTitle ?? "")
                }
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical)
        .multilineTextAlignment(.center)
    }
}

#Preview {
    NoContentView(title: "You haven't created any documents yet.", subTitle: "There is no content")
}
