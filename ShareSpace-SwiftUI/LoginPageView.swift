//
//  LoginPageView.swift
//  ShareSpace-SwiftUI
//
//  Created by Bob the Builder on 12/9/25.
//

import SwiftUI

struct LoginPageView: View {
    @State private var username = ""
    @State private var password = ""
    @State private var isLoggedIn = false
    
    var body: some View {
        NavigationStack{
            if isLoggedIn {
                HomeView(
                    username: username,
                    onLogout: {
                        print("Logging out...")
                        isLoggedIn = false
                        username = ""
                        password = ""
                    }
                )
            } else {
                ZStack {
                    BackgroundView(topColor: Color("ShareSpacePink"),
                                   bottomColor: Color("ShareSpaceLightPink"))
                    
                    VStack {
                        ZStack {
                            Image(systemName: "dollarsign")
                                .renderingMode(.template)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width:90, height:90)
                                .foregroundColor(.white)
                            
                            Image(systemName: "arrow.trianglehead.2.counterclockwise")
                                .renderingMode(.template)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width:190, height:190)
                                .foregroundColor(.white)
                                .rotationEffect(.degrees(130))
                        }
                        
                        Text("ShareSpace")
                            .font(.system(size: 40, weight: .bold, design: .default))
                            .foregroundColor(.indigo)
                            .padding(.top)
                        
                        Text("Lending App")
                            .font(.system(size: 28, weight: .medium, design: .default))
                            .foregroundColor(.white)
                            .padding(.bottom, 40)
                        
                        VStack (spacing: 20){
                            TextField("Username", text: $username)
                                .frame(width: 280, height: 50)
                                .padding(.horizontal)
                                .background(Color.white)
                                .cornerRadius(15)
                                .font(.system(size: 18))
                                .autocapitalization(.none)
                                .disableAutocorrection(true)
                            
                            SecureField("Password", text: $password)
                                .frame(width: 280, height: 50)
                                .padding(.horizontal)
                                .background(Color.white)
                                .cornerRadius(15)
                                .font(.system(size: 18))
                            
                            Button {
                                if !username.isEmpty && !password.isEmpty {
                                    isLoggedIn = true
                                }
                            } label: {
                                Text("LOGIN")
                                    .frame(width: 150, height: 50)
                                    .background(Color.white)
                                    .foregroundColor(Color("LightBlue"))
                                    .font(.system(size: 20, weight: .bold))
                                    .cornerRadius(15)
                            }
                        }
                    }
                }
            }
        }
    }
}

#Preview {
    LoginPageView()
}

struct BackgroundView: View {
    var topColor: Color
    var bottomColor: Color
    
    var body: some View {
        LinearGradient(
            gradient: Gradient(stops: [
                .init(color: topColor, location: 0.0),
                .init(color: topColor, location: 0.65),
                .init(color: bottomColor, location: 1.0)
            ]),
            startPoint: .top,
            endPoint: .bottomTrailing
        )
        .ignoresSafeArea()
    }
}
