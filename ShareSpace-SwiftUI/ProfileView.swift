import SwiftUI

struct ProfileView: View {
    let username: String
    let onLogout: () -> Void
    
    //go back to login screen
    @Environment(\.dismiss) private var dismiss
    //"About" section data storage
    @AppStorage("profile_about_text") private var aboutText: String = ""

    
    var body: some View {
        ZStack {
            BackgroundView(
                topColor: Color("ShareSpacePink"),
                bottomColor: Color("ShareSpaceLightPink")
            )
            
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    
                    // Header: avatar + name
                    HStack(spacing: 16) {
                        Image(systemName: "person.crop.circle.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 80, height: 80)
                            .foregroundColor(.white)
                            .shadow(radius: 5)
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text(username)
                                .font(.title.bold())
                                .foregroundColor(.white)
                            
                            Text("ShareSpace member")
                                .font(.subheadline)
                                .foregroundColor(.white.opacity(0.85))
                        }
                        
                        Spacer()
                    }
                    .padding(.top, 24)
                    
                    // Stats card
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Activity")
                            .font(.headline)
                            .foregroundColor(.white)
                        
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Items Listed")
                                    .font(.caption)
                                    .foregroundColor(.white.opacity(0.8))
                                Text("3")
                                    .font(.title3.bold())
                                    .foregroundColor(.white)
                            }
                            
                            Spacer()
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Active Borrows")
                                    .font(.caption)
                                    .foregroundColor(.white.opacity(0.8))
                                Text("1")
                                    .font(.title3.bold())
                                    .foregroundColor(.white)
                            }
                            
                            Spacer()
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Rating")
                                    .font(.caption)
                                    .foregroundColor(.white.opacity(0.8))
                                HStack(spacing: 4) {
                                    Image(systemName: "star.fill")
                                        .font(.caption)
                                    Text("4.9")
                                        .font(.title3.bold())
                                }
                                .foregroundColor(.white)
                            }
                        }
                    }
                    .padding()
                    .background(.white.opacity(0.18))
                    .cornerRadius(20)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.white.opacity(0.3), lineWidth: 1)
                    )
                    
                    // About card
                    VStack(alignment: .leading, spacing: 8) {
                        Text("About")
                            .font(.headline)
                            .foregroundColor(.white)
                        
                        ZStack(alignment: .topLeading) {
                            //Placeholder text
                            if aboutText.isEmpty {
                                Text("Tell others about yourself. Add a short bio.")
                                    .font(.subheadline)
                                    .foregroundColor(.white.opacity(0.6))
                                    .padding(.horizontal, 4)
                                    .padding(.vertical, 8)
                            }
                            //Editable text
                            TextEditor(text: $aboutText)
                                .font(.subheadline)
                                .foregroundColor(.white)
                                .scrollContentBackground(.hidden)
                                .frame(minHeight: 80, maxHeight: 140)
                        }
                    }
                    .padding()
                    .background(.white.opacity(0.18))
                    .cornerRadius(20)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.white.opacity(0.3), lineWidth: 1)
                    )
                    
                    // Settings-style list of actions
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Profile Actions")
                            .font(.headline)
                            .foregroundColor(.white)
                        
                        //View actual items
                        NavigationLink {
                            ItemsListedView()
                        } label: {
                            ProfileRow(icon: "list.bullet", title: "View Items Listed")
                        }
                        
                        //View active borrows
                        NavigationLink {
                            ActiveBorrowsView()
                        } label: {
                            ProfileRow(icon: "clock", title: "View Active Borrows")
                        }
                        
                        //View rating details
                        NavigationLink {
                            RatingsDetailView()
                        } label: {
                            ProfileRow(icon: "star", title: "Who Rated You")
                        }
                        
                        Button {
                            print("Logout")
                            onLogout()
                            dismiss()
                        } label: {
                            HStack (spacing: 12){
                                Image(systemName: "rectangle.portrait.and.arrow.right")
                                    .font(.body)
                                    .frame(width: 28, height: 28)
                                    .foregroundColor(.white)
                                Text("Logout")
                                    .foregroundColor(.white)
                                Spacer()
                                Image(systemName: "chevron.right")
                                    .font(.caption)
                                    .foregroundColor(.white.opacity(0.7))
                            }
                            .padding(.horizontal, 12)
                            .padding(.vertical, 10)
                            .background(.white.opacity(0.12))
                            .cornerRadius(14)
                        }
                    }
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 32)
            }
        }
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct ProfileRow: View {
    let icon: String
    let title: String
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.body)
                .frame(width: 28, height: 28)
                .foregroundColor(.white)
            
            Text(title)
                .foregroundColor(.white)
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(.white.opacity(0.7))
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(.white.opacity(0.12))
        .cornerRadius(14)
    }
}

struct ItemsListedView: View {
    var body: some View {
        ZStack {
            BackgroundView(
                topColor: Color("ShareSpacePink"),
                bottomColor: Color("ShareSpaceLightPink")
            )
            
            VStack(spacing: 12) {
                Text("Your Items Listed")
                    .font(.title2.bold())
                    .foregroundColor(.white)
                Text("In a full version of the app, this screen would show a list of everything you’ve listed to lend out.")
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.9))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 24)
            }
            .padding()
            
        }
        .navigationTitle("Items Listed")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct ActiveBorrowsView: View {
    var body: some View {
        ZStack {
            BackgroundView(
                topColor: Color("ShareSpacePink"),
                bottomColor: Color("ShareSpaceLightPink")
            )
            
            VStack(spacing: 12) {
                Text("Your Active Borrows")
                    .font(.title2.bold())
                    .foregroundColor(.white)
                
                Text("This screen would list items you are currently borrowing from others, with due dates and contact info.")
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.9))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 24)
            }
            .padding()
        }
        .navigationTitle("Active Borrows")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct RatingsDetailView: View {
    var body: some View {
        ZStack {
            BackgroundView(
                topColor: Color("ShareSpacePink"),
                bottomColor: Color("ShareSpaceLightPink")
            )
            
            VStack(spacing: 12) {
                Text("Your Ratings")
                    .font(.title2.bold())
                    .foregroundColor(.white)
                
                Text("Here you would see who rated you, their comments, and how your overall rating is calculated.")
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.9))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 24)
            }
            .padding()
        }
        .navigationTitle("Ratings")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        ProfileView(username: "Testing", onLogout: {})
    }
}
