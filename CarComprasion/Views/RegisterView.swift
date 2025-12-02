import SwiftUI
import FirebaseAuth

struct RegisterView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var errorMessage = ""
    @Binding var isLoggedIn: Bool // Bunu ekliyoruz

    var body: some View {
        VStack(spacing: 20) {
            Text("Kayıt Ol")
                .font(.largeTitle)
                .bold()

            TextField("Email", text: $email)
                .textFieldStyle(.roundedBorder)
                .autocapitalization(.none)

            SecureField("Şifre", text: $password)
                .textFieldStyle(.roundedBorder)

            Button("Kayıt Ol") {
                register()
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .cornerRadius(10)

            Text(errorMessage)
                .foregroundColor(.red)
        }
        .padding()
    }

    private func register() {
        Auth.auth().createUser(withEmail: email, password: password) { result, error in
            if let error = error {
                errorMessage = error.localizedDescription
            } else {
                isLoggedIn = true
            }
            errorMessage = "Kayıt başarılı!"
            isLoggedIn = true // Kayıt olunca ContentView SwiftData listesine geçer
        }
    }
}
