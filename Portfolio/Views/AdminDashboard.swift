import SwiftUI

struct Visitor: Codable, Identifiable {
    let id: Int
    let ip_address: String
    let country: String
    let city: String
    let created_at: String
}

class DashboardViewModel: ObservableObject {
    @Published var visitors: [Visitor] = []
    @Published var isLoading = false
    @Published var errorMessage: String? = nil
    
    // Replace with actual URL (e.g. your Vercel API or local IP address)
    let apiURL = "http://192.168.1.100:5000/api/admin/visitors"
    
    func fetchVisitors() {
        guard let url = URL(string: apiURL) else { return }
        
        isLoading = true
        errorMessage = nil
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        // request.addValue("Bearer YOUR_TOKEN", forHTTPHeaderField: "Authorization")
        
        URLSession.shared.dataTask(with: request) { [weak self] data, response, error in
            DispatchQueue.main.async {
                self?.isLoading = false
                
                if let error = error {
                    self?.errorMessage = "API Error: \(error.localizedDescription)"
                    return
                }
                
                guard let data = data else {
                    self?.errorMessage = "No data received."
                    return
                }
                
                do {
                    let decodedData = try JSONDecoder().decode([Visitor].self, from: data)
                    self?.visitors = decodedData
                } catch {
                    self?.errorMessage = "Failed to decode data."
                }
            }
        }.resume()
    }
}

struct AdminDashboard: View {
    @Binding var isAuthenticated: Bool
    @StateObject private var viewModel = DashboardViewModel()
    
    var body: some View {
        NavigationView {
            ZStack {
                Color.Theme.background.ignoresSafeArea()
                
                if viewModel.isLoading {
                    ProgressView().progressViewStyle(CircularProgressViewStyle(tint: .white))
                } else if let error = viewModel.errorMessage {
                    VStack {
                        Text(error)
                            .foregroundColor(.red)
                            .padding()
                        Button("Retry") {
                            viewModel.fetchVisitors()
                        }
                        .padding()
                        .background(Color.Theme.accent)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                    }
                } else {
                    List(viewModel.visitors) { visitor in
                        VStack(alignment: .leading, spacing: 5) {
                            HStack {
                                Text(visitor.ip_address)
                                    .font(.headline)
                                    .foregroundColor(.white)
                                Spacer()
                                Text(String(visitor.created_at.prefix(10)))
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                            Text("\(visitor.city), \(visitor.country)")
                                .font(.subheadline)
                                .foregroundColor(Color.Theme.accent)
                        }
                        .padding(.vertical, 5)
                        .listRowBackground(Color.Theme.cardBackground)
                    }
                    .scrollContentBackground(.hidden)
                }
            }
            .navigationTitle("Admin Panel")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        isAuthenticated = false
                    }) {
                        Text("Logout")
                            .fontWeight(.bold)
                            .foregroundColor(Color.Theme.accent)
                    }
                }
            }
        }
        .preferredColorScheme(.dark)
        .onAppear {
            viewModel.fetchVisitors()
        }
    }
}
