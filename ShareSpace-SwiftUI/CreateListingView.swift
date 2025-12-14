//
//  CreateListingView.swift
//  ShareSpace-SwiftUI
//
//  Created by Bob the Builder on 12/9/25.
//

import SwiftUI

struct CreateListingView: View {
    var body: some View {
        ZStack {
            BackgroundView(
                topColor: Color("ShareSpacePink"),
                bottomColor: Color("ShareSpaceLightPink")
            )
            
            Text("Create a new listing")
                .font(.title2)
                .foregroundColor(.white)
        }
        .navigationTitle("New Listing")
    }
}

#Preview {
    NavigationStack {
        CreateListingView()
    }
}
