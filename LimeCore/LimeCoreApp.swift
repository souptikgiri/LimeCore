//
//  LimeCoreApp.swift
//  LimeCore
//
//  Created by Souptik on 25/12/25.
//

import SwiftUI
import Combine

@main
struct LimeCoreApp: App {
    var body: some Scene {
        WindowGroup {
            LimeCoreRootView()
        }
    }
}

// MARK: - 1. THEME ENGINE
struct LimeTheme {
    static let lime = Color(red: 226/255, green: 255/255, blue: 49/255)
    static let charcoal = Color(red: 26/255, green: 26/255, blue: 26/255)
    static let surface = Color(red: 38/255, green: 38/255, blue: 38/255)
    static let darkBg = Color.black
    
    static func haptic(_ style: UIImpactFeedbackGenerator.FeedbackStyle = .medium) {
        let generator = UIImpactFeedbackGenerator(style: style)
        generator.impactOccurred()
    }
}

// MARK: - 2. GLOBAL NAVIGATION ROUTER
enum LimePage: Hashable {
    case explore, metrics, assistant, profile, detail(String)
}

class LimeRouter: ObservableObject {
    @Published var path = NavigationPath()
    @Published var selectedTab: Int = 0
    
    func navigate(to page: LimePage) {
        LimeTheme.haptic(.light)
        path.append(page)
    }
}

// MARK: - 3. ROOT VIEW CONTAINER
struct LimeCoreRootView: View {
    @StateObject private var router = LimeRouter()
    
    var body: some View {
        NavigationStack(path: $router.path) {
            ZStack(alignment: .bottom) {
                LimeTheme.darkBg.ignoresSafeArea()
                
                // Page Transition Logic
                Group {
                    switch router.selectedTab {
                    case 0: ExplorerPageView()
                    case 1: AnalyticsPageView()
                    case 2: AIAssistantView()
                    case 3: SettingsPageView()
                    default: ExplorerPageView()
                    }
                }
                .transition(.opacity.combined(with: .move(edge: .bottom)))
                .id(router.selectedTab)
                
                InteractiveDock(selectedTab: $router.selectedTab)
            }
            .navigationDestination(for: LimePage.self) { page in
                switch page {
                case .detail(let title): DetailLandingPage(title: title)
                default: Color.black
                }
            }
        }
        .environmentObject(router)
    }
}

// MARK: - 4. SCREEN 1: EXPLORER
struct ExplorerPageView: View {
    @EnvironmentObject var router: LimeRouter
    
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 30) {
                // Header
                HStack {
                    VStack(alignment: .leading) {
                        Text("LimeCore").font(.caption).bold().foregroundColor(LimeTheme.lime)
                        Text("Discovery").font(.system(size: 38, weight: .black)).foregroundColor(.white)
                    }
                    Spacer()
                    Image("Image1").resizable().scaledToFill().frame(width: 55, height: 55).clipShape(Circle())
                }
                
                // Interactive Hero Card
                Button(action: { router.navigate(to: .detail("AI Culinary Trends")) }) {
                    ZStack(alignment: .bottomLeading) {
                        Image("Image")
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(height: 420)
                            .clipShape(RoundedRectangle(cornerRadius: 45))
                        
                        VStack(alignment: .leading, spacing: 10) {
                            Text("NEW RELEASE").font(.caption2).bold().padding(.horizontal, 10).padding(.vertical, 5).background(LimeTheme.lime).cornerRadius(8).foregroundColor(.black)
                            Text("Green Kitchen Tech").font(.title.bold()).foregroundColor(.white)
                        }
                        .padding(35)
                    }
                }
                .buttonStyle(PlainButtonStyle())
                
                Text("Popular Modules").font(.title2.bold()).foregroundColor(.white)
                
                HStack(spacing: 20) {
                    CategoryNode(icon: "bolt.fill", label: "Energy")
                    CategoryNode(icon: "heart.fill", label: "Health")
                    CategoryNode(icon: "cpu.fill", label: "Core AI")
                }
                
                Spacer(minLength: 120)
            }
            .padding()
        }
    }
}

// MARK: - 5. SCREEN 2: ANALYTICS
struct AnalyticsPageView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 25) {
                Text("System Core").font(.system(size: 38, weight: .black)).foregroundColor(.white)
                
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 18) {
                    MetricTile(title: "Efficiency", val: "94%", color: LimeTheme.lime)
                    MetricTile(title: "Active Users", val: "1.2k", color: .blue)
                    MetricTile(title: "Response", val: "24ms", color: .purple)
                    MetricTile(title: "Optimization", val: "+18%", color: .orange)
                }
                
                Text("Performance History").font(.title2.bold()).foregroundColor(.white)
                
                Image("Image")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(height: 180)
                    .clipShape(RoundedRectangle(cornerRadius: 30))
                    .overlay(Color.black.opacity(0.3))
                
                Spacer(minLength: 120)
            }
            .padding()
        }
    }
}

// MARK: - 6. SCREEN 3: AI ASSISTANT
struct AIAssistantView: View {
    @State private var chatInput = ""
    
    var body: some View {
        VStack {
            Spacer()
            Image("Imag").resizable().scaledToFill().frame(width: 120, height: 120).clipShape(Circle()).overlay(Circle().stroke(LimeTheme.lime, lineWidth: 4))
            
            Text("LimeCore AI").font(.title.bold()).foregroundColor(.white).padding(.top)
            Text("Ready for instructions...").foregroundColor(.gray)
            
            Spacer()
            
            HStack {
                TextField("Ask LimeCore...", text: $chatInput)
                    .padding()
                    .background(LimeTheme.surface)
                    .cornerRadius(25)
                    .foregroundColor(.white)
                
                Button(action: { LimeTheme.haptic(.heavy) }) {
                    Circle().fill(LimeTheme.lime).frame(width: 55, height: 55)
                        .overlay(Image(systemName: "paperplane.fill").foregroundColor(.black))
                }
            }
            .padding()
            .padding(.bottom, 110)
        }
    }
}

// MARK: - COMPONENT LIBRARY
struct MetricTile: View {
    let title: String; let val: String; let color: Color
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title).font(.caption).foregroundColor(.gray)
            Text(val).font(.title2.bold()).foregroundColor(.white)
            Rectangle().fill(color).frame(height: 4).cornerRadius(2)
        }
        .padding(22).background(LimeTheme.surface).cornerRadius(30)
        .onTapGesture { LimeTheme.haptic() }
    }
}

struct CategoryNode: View {
    let icon: String; let label: String
    var body: some View {
        VStack(spacing: 12) {
            Circle().fill(LimeTheme.surface).frame(width: 70, height: 70)
                .overlay(Image(systemName: icon).foregroundColor(LimeTheme.lime).font(.title3))
            Text(label).font(.caption).bold().foregroundColor(.white)
        }
    }
}

struct InteractiveDock: View {
    @Binding var selectedTab: Int
    var body: some View {
        HStack(spacing: 40) {
            DockIcon(name: "house.fill", id: 0, selection: $selectedTab)
            DockIcon(name: "chart.pie.fill", id: 1, selection: $selectedTab)
            DockIcon(name: "sparkles", id: 2, selection: $selectedTab)
            DockIcon(name: "gearshape.fill", id: 3, selection: $selectedTab)
        }
        .padding(.horizontal, 35).padding(.vertical, 22)
        .background(.ultraThinMaterial).clipShape(Capsule())
        .padding(.bottom, 30)
    }
}

struct DockIcon: View {
    let name: String; let id: Int; @Binding var selection: Int
    var body: some View {
        Image(systemName: name)
            .font(.title3)
            .foregroundColor(selection == id ? LimeTheme.lime : .gray)
            .scaleEffect(selection == id ? 1.2 : 1.0)
            .onTapGesture {
                withAnimation(.spring()) { selection = id }
                LimeTheme.haptic(.light)
            }
    }
}

struct DetailLandingPage: View {
    let title: String
    var body: some View {
        ZStack {
            LimeTheme.darkBg.ignoresSafeArea()
            VStack {
                Image("Image3")
                    .resizable().aspectRatio(contentMode: .fill).frame(height: 350).clipped()
                    .cornerRadius(20)
                Text(title).font(.largeTitle.bold()).foregroundColor(LimeTheme.lime).padding()
                Spacer()
            }
        }
    }
}

struct SettingsPageView: View {
    var body: some View {
        VStack {
            HeaderBar(title: "Settings")
            List {
                Section {
                    Label("Sync Status", systemImage: "checkmark.circle.fill").foregroundColor(LimeTheme.lime)
                    Label("Core Version 1.0.4", systemImage: "info.circle")
                }
                .listRowBackground(LimeTheme.surface)
                .foregroundColor(.white)
            }
            .scrollContentBackground(.hidden)
        }
        .background(Color.black)
    }
}

struct HeaderBar: View {
    let title: String
    var body: some View {
        HStack {
            Text(title)
                .font(.largeTitle.bold())
                .foregroundColor(.white)
            Spacer()
        }
        .padding()
        .background(LimeTheme.darkBg)
    }
}

#Preview {
    LimeCoreRootView()
}
