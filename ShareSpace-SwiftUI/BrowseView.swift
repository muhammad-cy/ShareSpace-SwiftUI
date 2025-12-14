//
//  BrowseView.swift
//  ShareSpace-SwiftUI
//
//  Created by Bob the Builder on 12/9/25.
//

import SwiftUI

struct BrowseView: View {
    var body: some View {
        ZStack {
            BackgroundView(
                topColor: Color("ShareSpacePink"),
                bottomColor: Color("ShareSpaceLightPink")
            )
            
            Text("Browse items here")
                .font(.title2)
                .foregroundColor(.white)
        }
        .navigationTitle("Browse")
    }
}

#Preview {
    NavigationStack {
        BrowseView()
    }
}
