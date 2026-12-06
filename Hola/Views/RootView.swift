import SwiftUI

struct RootView: View {
    var body: some View {
        TabView {
            LearnView()
                .tabItem { Label("Learn", systemImage: "book.fill") }

            PracticeView()
                .tabItem { Label("Practice", systemImage: "arrow.triangle.2.circlepath") }

            StatsView()
                .tabItem { Label("Progress", systemImage: "chart.bar.fill") }
        }
    }
}
