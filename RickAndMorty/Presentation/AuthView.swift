//
//  AuthView.swift
//  RickAndMorty
//
//  Created by David Gonzalez Jaenes on 12/4/24.
//


import SwiftUI

struct AuthView: View {
    @StateObject private var viewModel = ViewModelProvaider.viewModelAuhtView()
    @State private var showAlert = false
    @EnvironmentObject private var session: SessionState

    var body: some View {
        VStack {
            headerView

            if viewModel.isAuthenticating {
                ProgressView()
            } else {
                formView
            }
        }
        .onChange(of: viewModel.isAuthenticated) { isAuth in
            if isAuth {
                session.isAuthenticated = true
            }
        }
    }
}

private extension AuthView {
    var headerView: some View {
        VStack {
            Text("RICK AND MORTY WORLD")
                .font(.largeTitle.bold())
                .foregroundColor(.black)

            Image("home")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 200, height: 200)
        }
    }

    var formView: some View {
        VStack {
            Picker("Mode", selection: $viewModel.mode) {
                Text("Sign In").tag(AuthMode.signIn)
                Text("Sign Up").tag(AuthMode.signUp)
            }
            .pickerStyle(.segmented)

            TextField("Email", text: $viewModel.email)
                .padding([.top, .leading, .bottom], 5)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .background(Color(red: 220/255, green: 220/255, blue: 220/255))
                .cornerRadius(3)

            SecureField("Password", text: $viewModel.password)
                .padding([.top, .leading, .bottom], 5)
                .background(Color(red: 220/255, green: 220/255, blue: 220/255))
                .cornerRadius(3)

            if viewModel.mode == .signUp {
                SecureField("Confirm Password", text: $viewModel.confirmPassword)
                    .padding([.top, .leading, .bottom], 5)
                    .background(Color(red: 220/255, green: 220/255, blue: 220/255))
                    .cornerRadius(3)
            }

            Button {
                viewModel.authenticate()
            } label: {
                Text(viewModel.mode == .signIn ? "Sign In" : "Sign Up")
                    .foregroundColor(.white)
            }
            .frame(width: 100, height: 40)
            .background(Color.black)
            .cornerRadius(6)
        }
        .padding(.all, 10)
        .background(Color.white)
        .alert("Error", isPresented: $showAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(viewModel.errorMessage ?? "Unknown error")
        }
        .onChange(of: viewModel.errorMessage) { errorMessage in
            showAlert = errorMessage != nil
        }
    }
}

struct AuthView_Previews: PreviewProvider {
    static var previews: some View {
        AuthView()
    }
}
