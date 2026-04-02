import SwiftUI

struct ContentView: View {
    @State private var isAnimating = false
    @State private var showAdminLogin = false
    @State private var tapCount = 0
    @State private var isAuthenticated = false
    @State private var passcode = ""
    @State private var isLoginShaking = false

    var body: some View {
        if isAuthenticated {
            AdminDashboard(isAuthenticated: $isAuthenticated)
        } else {
            ZStack {
                // Background Layer
                Color.Theme.background.ignoresSafeArea()
                
                // Glowing Orbs
                Circle()
                    .fill(Color.Theme.accent)
                    .blur(radius: 100)
                    .frame(width: 300, height: 300)
                    .offset(x: isAnimating ? 150 : -50, y: isAnimating ? -200 : -100)
                    .animation(Animation.easeInOut(duration: 4).repeatForever(autoreverses: true), value: isAnimating)
                
                Circle()
                    .fill(Color.Theme.gradientStart)
                    .blur(radius: 120)
                    .frame(width: 350, height: 350)
                    .offset(x: isAnimating ? -100 : 100, y: isAnimating ? 200 : 300)
                    .animation(Animation.easeInOut(duration: 5).repeatForever(autoreverses: true), value: isAnimating)
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 30) {
                        Spacer().frame(height: 60)
                        
                        // Profile Avatar / Logo
                        ZStack {
                            Circle()
                                .stroke(LinearGradient(
                                    colors: [Color.Theme.accent, .white],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ), lineWidth: 2)
                                .frame(width: 140, height: 140)
                                .shadow(color: Color.Theme.accent.opacity(0.3), radius: 15)
                            
                            // Kullanıcı bu resmi Assets içerisine eklediğinde otomatik görünecek.
                            Image("AMSTLogo")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 120, height: 120)
                                .clipShape(Circle())
                        }
                        .scaleEffect(isAnimating ? 1.0 : 0.5)
                        .opacity(isAnimating ? 1.0 : 0.0)
                        .animation(.spring(response: 0.6, dampingFraction: 0.5), value: isAnimating)
                        
                        // Actionable Identity Block (Hidden Gesture)
                        VStack(spacing: 12) {
                            Text("ATABERK DUDU")
                                .font(.system(size: 34, weight: .heavy, design: .default))
                                .foregroundColor(Color.Theme.textPrimary)
                                .tracking(2)
                            
                            Text("Senior Software Engineer & Tech Lead")
                                .font(.system(size: 16, weight: .medium))
                                .foregroundColor(Color.Theme.accent)
                        }
                        .contentShape(Rectangle()) // Ensures tap is registered on the whole VStack
                        .onTapGesture(count: 5) {
                            withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
                                showAdminLogin = true
                            }
                        }
                        .offset(y: isAnimating ? 0 : 30)
                        .opacity(isAnimating ? 1.0 : 0.0)
                        .animation(.spring(response: 0.6, dampingFraction: 0.6).delay(0.2), value: isAnimating)
                        
                        // Glassmorphism Card
                        VStack(spacing: 15) {
                            Text("Building digital experiences with modern web technologies, focusing on performance, design, and user experience.")
                                .font(.system(size: 16, weight: .regular))
                                .foregroundColor(Color.Theme.textSecondary)
                                .multilineTextAlignment(.center)
                                .lineSpacing(6)
                        }
                        .padding(25)
                        .background(
                            RoundedRectangle(cornerRadius: 24, style: .continuous)
                                .fill(Color.Theme.cardBackground.opacity(0.4))
                        )
                        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 24, style: .continuous))
                        .overlay(
                            RoundedRectangle(cornerRadius: 24, style: .continuous)
                                .stroke(Color.white.opacity(0.15), lineWidth: 1)
                        )
                        .shadow(color: Color.black.opacity(0.3), radius: 20, x: 0, y: 10)
                        .padding(.horizontal, 20)
                        .offset(y: isAnimating ? 0 : 40)
                        .opacity(isAnimating ? 1.0 : 0.0)
                        .animation(.spring(response: 0.7, dampingFraction: 0.7).delay(0.4), value: isAnimating)
                        
                        // Demo Buttons
                        HStack(spacing: 15) {
                            Button(action: {}) {
                                Text("Download CV")
                                    .fontWeight(.bold)
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 16)
                                    .background(Color.Theme.accent)
                                    .cornerRadius(14)
                                    .shadow(color: Color.Theme.accent.opacity(0.5), radius: 10, y: 5)
                            }
                            
                            Button(action: {}) {
                                Text("Contact Me")
                                    .fontWeight(.bold)
                                    .foregroundColor(Color.Theme.textPrimary)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 16)
                                    .background(Color.white.opacity(0.08))
                                    .cornerRadius(14)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 14)
                                            .stroke(Color.white.opacity(0.2), lineWidth: 1)
                                    )
                            }
                        }
                        .padding(.horizontal, 20)
                        .offset(y: isAnimating ? 0 : 50)
                        .opacity(isAnimating ? 1.0 : 0.0)
                        .animation(.spring(response: 0.7, dampingFraction: 0.7).delay(0.6), value: isAnimating)
                    }
                }
                
                // Admin Glass Modal Overlay
                if showAdminLogin {
                    Color.black.opacity(0.4)
                        .ignoresSafeArea()
                        .onTapGesture {
                            withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                                showAdminLogin = false
                                passcode = ""
                            }
                        }
                        .zIndex(1)
                    
                    VStack {
                        Spacer()
                        VStack(spacing: 20) {
                            Text("Admin Access")
                                .font(.title2)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                            
                            SecureField("Enter Passcode", text: $passcode)
                                .padding()
                                .background(Color.white.opacity(0.1))
                                .cornerRadius(12)
                                .foregroundColor(.white)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 12)
                                        .stroke(Color.Theme.accent.opacity(0.5), lineWidth: 1)
                                )
                                .offset(x: isLoginShaking ? -10 : 0) // Basic shake visual logic
                                .animation(.default, value: isLoginShaking)
                            
                            Button(action: {
                                if passcode == "1234" {
                                    withAnimation {
                                        showAdminLogin = false
                                        isAuthenticated = true
                                    }
                                } else {
                                    isLoginShaking = true
                                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) { isLoginShaking = false }
                                }
                            }) {
                                Text("Unlock")
                                    .fontWeight(.bold)
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 16)
                                    .background(Color.Theme.accent)
                                    .cornerRadius(12)
                            }
                        }
                        .padding(30)
                        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 30, style: .continuous))
                        .overlay(
                            RoundedRectangle(cornerRadius: 30, style: .continuous)
                                .stroke(Color.white.opacity(0.2), lineWidth: 1)
                        )
                        .padding(.horizontal, 20)
                        .padding(.bottom, 40)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                    }
                    .zIndex(2)
                }
            }
            .onAppear {
                isAnimating = true
            }
        }
    }
}
