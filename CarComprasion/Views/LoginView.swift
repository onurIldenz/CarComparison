import SwiftUI
import FirebaseAuth
import GoogleSignIn
import AuthenticationServices
import UIKit

struct LoginView: View {
    @Binding var isLoggedIn: Bool
    @State private var email = ""
    @State private var password = ""
    @State private var errorMessage = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Text("Giriş Yap")
                    .font(.largeTitle)
                    .bold()
                
                // Email & Password
                TextField("Email", text: $email)
                    .textFieldStyle(.roundedBorder)
                    .keyboardType(.emailAddress)
                    .autocapitalization(.none)
                
                SecureField("Şifre", text: $password)
                    .textFieldStyle(.roundedBorder)
                
                Button("Email ile Giriş") { loginWithEmail() }
                    .buttonStyle(.borderedProminent)
                
                Button("Kayıt Ol") { registerWithEmail() }
                    .buttonStyle(.bordered)
                
                // Google Sign-In (Google marka kılavuzuna uygun stil)
                Button(action: { signInWithGoogle() }) {
                    HStack(spacing: 12) {
                        Image("google_g_logo") // Assets'e ekleyin
                            .resizable()
                            .scaledToFit()
                            .frame(width: 18, height: 18)
                        Text("Google ile Giriş Yap")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.black)
                    }
                    .frame(maxWidth: .infinity, minHeight: 48)
                    .background(Color.white)
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color(UIColor.systemGray4), lineWidth: 1)
                    )
                    .cornerRadius(8)
                    .shadow(color: Color.black.opacity(0.05), radius: 2, x: 0, y: 1)
                }
                .padding(.top, 4)

                // Apple Sign-In
                SignInWithAppleButton(.signIn, onRequest: { request in
                    request.requestedScopes = [.fullName, .email]
                }, onCompletion: { result in
                    handleAppleSignIn(result)
                })
                .signInWithAppleButtonStyle(.black)
                .frame(height: 45)
                .cornerRadius(10)
                
                if !errorMessage.isEmpty {
                    Text(errorMessage)
                        .foregroundColor(.red)
                        .multilineTextAlignment(.center)
                }
            }
            .padding()
        }
    }

    // MARK: - Email/Password
    private func loginWithEmail() {
        Auth.auth().signIn(withEmail: email, password: password) { result, error in
            if let error = error { errorMessage = error.localizedDescription }
            else { isLoggedIn = true }
        }
    }
    
    private func registerWithEmail() {
        Auth.auth().createUser(withEmail: email, password: password) { result, error in
            if let error = error { errorMessage = error.localizedDescription }
            else { isLoggedIn = true }
        }
    }
    
    // MARK: - Google Sign In
    private func signInWithGoogle() {
        guard let presentingVC = UIApplication.shared.topMostViewController() else {
            errorMessage = "Sunum için uygun bir ekran bulunamadı."
            return
        }

        GIDSignIn.sharedInstance.signIn(withPresenting: presentingVC) { signInResult, error in
            if let error = error { errorMessage = error.localizedDescription; return }
            guard let user = signInResult?.user else { errorMessage = "Google kullanıcısı alınamadı."; return }
            guard let idToken = user.idToken?.tokenString else { errorMessage = "ID token alınamadı."; return }
            let accessToken = user.accessToken.tokenString

            let credential = GoogleAuthProvider.credential(withIDToken: idToken, accessToken: accessToken)
            Auth.auth().signIn(with: credential) { result, error in
                if let error = error { errorMessage = error.localizedDescription }
                else { isLoggedIn = true }
            }
        }
    }
    
    // MARK: - Apple Sign In
    private func handleAppleSignIn(_ result: Result<ASAuthorization, Error>) {
        switch result {
        case .success(let auth):
            if let credential = auth.credential as? ASAuthorizationAppleIDCredential,
               let tokenData = credential.identityToken,
               let _ = String(data: tokenData, encoding: .utf8) {

                let provider = OAuthProvider(providerID: "apple.com")
                provider.getCredentialWith(nil) { authCredential, error in
                    if let error = error { errorMessage = error.localizedDescription; return }
                    guard let authCredential = authCredential else { return }

                    Auth.auth().signIn(with: authCredential) { result, error in
                        if let error = error { errorMessage = error.localizedDescription }
                        else { isLoggedIn = true }
                    }
                }
            }
        case .failure(let error):
            errorMessage = error.localizedDescription
        }
    }
}

private extension UIApplication {
    func topMostViewController(base: UIViewController? = {
        let scenes = UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
        let keyWindow = scenes
            .flatMap { $0.windows }
            .first { $0.isKeyWindow }
        return keyWindow?.rootViewController
    }()) -> UIViewController? {
        if let nav = base as? UINavigationController {
            return topMostViewController(base: nav.visibleViewController)
        }
        if let tab = base as? UITabBarController {
            return topMostViewController(base: tab.selectedViewController)
        }
        if let presented = base?.presentedViewController {
            return topMostViewController(base: presented)
        }
        return base
    }
}
