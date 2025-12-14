//
//  ShareSpace_SwiftUIApp.swift
//  ShareSpace-SwiftUI
//
//  Created by Bob the Builder on 12/7/25.
//

import SwiftUI

@main
struct ShareSpace_SwiftUIApp: App {
    @StateObject private var locationManager = LocationManager()   // NEW

    var body: some Scene {
        WindowGroup {
            LoginPageView()
                .environmentObject(locationManager)                // NEW
        }
    }
}


