//
//  RickAndMortyApp.swift
//  RickAndMorty
//

import SwiftUI
import FirebaseCore
import FirebaseAuth

final class SessionState: ObservableObject {
    @Published var isAuthenticated: Bool

    init() {
        self.isAuthenticated = Auth.auth().currentUser != nil
    }
}

class AppDelegate: NSObject, UIApplicationDelegate {
    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {
        FirebaseApp.configure()
        return true
    }
}

@main
struct RickAndMortyApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    @StateObject private var session = SessionState()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(session)
        }
    }
}

struct RootView: View {
    @EnvironmentObject private var session: SessionState

    var body: some View {
        Group {
            if session.isAuthenticated {
                MainView()
            } else {
                AuthView()
            }
        }
    }
}
