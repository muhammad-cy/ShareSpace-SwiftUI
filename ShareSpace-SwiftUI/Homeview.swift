//
//  Homeview.swift
//  ShareSpace-SwiftUI
//
//  Created by Bob the Builder on 12/8/25.
//

import SwiftUI

struct HomeView: View {
    let username: String
    let onLogout: () -> Void
    
    var body: some View {
        ZStack {
            BackgroundView(
                topColor: Color("ShareSpacePink"),
                bottomColor: Color("ShareSpaceLightPink")
            )
            
            VStack(alignment: .leading, spacing: 24) {
                // Top row: welcome text + profile button
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Welcome,")
                            .font(.title3)
                            .foregroundColor(.white.opacity(0.9))
                        
                        Text(username)
                            .font(.largeTitle.bold())
                            .foregroundColor(.white)
                    }
                    
                    Spacer()
                    
                    NavigationLink {
                        ProfileView(
                            username: username,
                            onLogout: onLogout)
                    } label: {
                        Image(systemName: "person.crop.circle.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 44, height: 44)
                            .foregroundColor(.white)
                            .shadow(radius: 5)
                    }
                }
                .padding(.top, 40)
                
                Spacer()
                
                // Main action buttons
                VStack(spacing: 24) {
                    NavigationLink {
                        BrowseView()
                    } label: {
                        HomeActionButton(
                            icon: "magnifyingglass.circle.fill",
                            title: "Browse Borrows",
                            subtitle: "See what others are lending"
                        )
                    }
                    
                    NavigationLink {
                        CreateListingView()
                    } label: {
                        HomeActionButton(
                            icon: "plus.circle.fill",
                            title: "List an Item",
                            subtitle: "Share something you’re not using"
                        )
                    }
                    
                    HomeSuggestionsCard()
                    HomeLocationCard()
                }
                
                Spacer()
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 32)
        }
        .navigationBarBackButtonHidden(true)
        // so can't go back to login with swipe
    }
}

// Reusable “card” style button
struct HomeActionButton: View {
    let icon: String
    let title: String
    let subtitle: String
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .resizable()
                .scaledToFit()
                .frame(width: 56, height: 56)
                .foregroundColor(.white)
                .shadow(radius: 4)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                    .foregroundColor(.white)
                
                Text(subtitle)
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.85))
                    .multilineTextAlignment(.leading)
            }

            Spacer()
        }
        .padding()
        .background(.white.opacity(0.18))
        .cornerRadius(20)
        .overlay(RoundedRectangle(cornerRadius: 20).stroke(Color.white.opacity(0.3),             lineWidth: 1)
        )
    }
}

struct HomeSuggestionsCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("New to ShareSpace?")
                .font(.headline)
                .foregroundColor(.white)
            
            Text("Start by listing one small thing you rarely use, or get inspired by what others often share.")
                .font(.subheadline)
                .foregroundColor(.white.opacity(0.9))

            // “Get inspired” suggestions
            HStack(spacing: 16) {
                VStack(alignment: .leading, spacing: 4) {
                    Image(systemName: "wrench.and.screwdriver")
                        .font(.title3)
                    Text("Tools")
                        .font(.caption)
                }

                VStack(alignment: .leading, spacing: 4) {
                    Image(systemName: "book.closed")
                        .font(.title3)
                    Text("Books")
                        .font(.caption)
                }

                VStack(alignment: .leading, spacing: 4) {
                    Image(systemName: "gamecontroller")
                        .font(.title3)
                    Text("Games")
                        .font(.caption)
                }
            }
            .foregroundColor(.white)
        }
        .padding()
        .background(.white.opacity(0.18))
        .cornerRadius(20)
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.white.opacity(0.3), lineWidth: 1)
        )
    }
}


struct HomeLocationCard: View {
    @EnvironmentObject var locationManager: LocationManager
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Location")
                .font(.headline)
                .foregroundColor(.white)
            
            HStack(alignment: .center, spacing: 12) {
                Image(systemName: "mappin.and.ellipse")
                    .font(.title2)
                    .foregroundColor(.white)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text("Your area")
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.8))
                    
                    // Use the city name from the location manager
                    Text(locationManager.cityName)
                        .font(.subheadline.bold())
                        .foregroundColor(.white)
                }
                
                Spacer()
                
                Button {
                    print("Requesting location permission")
                    locationManager.requestLocationPermission()
                } label: {
                    Text("Use my location")
                        .font(.caption.bold())
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(Color.white.opacity(0.2))
                        .cornerRadius(12)
                }
            }

            Text("We’ll use your approximate area to show nearby items.")
                .font(.caption)
                .foregroundColor(.white.opacity(0.9))
        }
        .padding()
        .background(.white.opacity(0.18))
        .cornerRadius(20)
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.white.opacity(0.3), lineWidth: 1)
        )
    }
}


#Preview {
    HomeView(username: "Testing", onLogout: {})
        .environmentObject(LocationManager())
}

