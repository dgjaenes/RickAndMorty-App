//
//  MainView.swift
//  RickAndMorty
//
//  Created by David Gonzalez Jaenes on 13/4/24.
//

import SwiftUI
import Firebase

struct MainView: View {
    
    @EnvironmentObject private var session: SessionState
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading) {
                
                HStack {
                    Image("home")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 100, height: 100)
                    
                    Text("RICK AND MORTY WORLD")
                        .font(.title)
                        .foregroundColor(.black)
                }
                
                VStack(alignment: .leading) {
                    
                    NavigationLink(destination: CharacterListView()) {
                        ZStack {
                            Image("characters")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                            
                            Text("Characters")
                                .font(.largeTitle.bold())
                                .foregroundColor(.white)
                                .padding()
                                .shadow(color: .gray, radius: 5, x: 3, y: 3)
                        }
                    }
                    
                    NavigationLink(destination: LocationsListView()) {
                        ZStack {
                            Image("locations")
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                            
                            Text("Locations")
                                .font(.largeTitle.bold())
                                .foregroundColor(.white)
                                .padding()
                                .shadow(color: .gray, radius: 5, x: 3, y: 3)
                        }
                    }
                }
                .padding(.vertical, 25)
                .background(Color.black)
            }
            .navigationTitle("")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        logout()
                    } label: {
                        Image(systemName: "person.badge.minus.fill")
                    }
                }
            }
        }
        .accentColor(.black)
    }
    
    private func logout() {
        do {
            try Auth.auth().signOut()
            session.isAuthenticated = false
            Analytics.logEvent("close_sesion", parameters: nil)
        } catch {
            Analytics.logEvent("error_close_sesion", parameters: nil)
        }
    }
}

struct Main_Previews: PreviewProvider {
    static var previews: some View {
        MainView()
    }
}
