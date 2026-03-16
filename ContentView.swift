import SwiftUI

// MARK: - Home Screen
struct ContentView: View {
    let books = [
        "The Great Gatsby",
        "To Kill a Mockingbird",
        "1984",
        "Pride and Prejudice",
        "The Catcher in the Rye"
    ]

    @State private var path = NavigationPath()

    var body: some View {
        NavigationStack(path: $path) {
            VStack(spacing: 16) {
                Text("Welcome to Book Library!")
                    .font(.title)
                    .multilineTextAlignment(.center)
                    .padding(.top)

                List(books, id: \.self) { book in
                    NavigationLink(value: book) {
                        Text(book)
                    }
                }
            }
            .navigationTitle("Home")
            .navigationDestination(for: String.self) { book in
                DetailView(title: book, path: $path)
            }
        }
    }
}

// MARK: - Detail Screen
struct DetailView: View {
    let title: String
    @Binding var path: NavigationPath

    var body: some View {
        VStack(spacing: 24) {
            Text(title)
                .font(.largeTitle)
                .multilineTextAlignment(.center)
                .padding()

            NavigationLink(value: "info") {
                Text("More Info")
                    .frame(width: 180, height: 50)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
        }
        .navigationTitle("Detail")
        .navigationDestination(for: String.self) { _ in
            InfoView(path: $path)
        }
    }
}

// MARK: - Info Screen
struct InfoView: View {
    @Binding var path: NavigationPath

    var body: some View {
        VStack(spacing: 24) {
            Text("About This App")
                .font(.title)

            Text("This is a multi-screen navigation app built with SwiftUI. It demonstrates how to use NavigationStack, NavigationLink, and pass data between screens.")
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Button("Go Back") {
                path = NavigationPath()
            }
            .frame(width: 180, height: 50)
            .background(Color.orange)
            .foregroundColor(.white)
            .cornerRadius(10)
        }
        .navigationTitle("Info")
    }
}

#Preview {
    ContentView()
}
