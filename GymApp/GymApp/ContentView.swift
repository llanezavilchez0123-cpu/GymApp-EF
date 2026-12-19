import SwiftUI


struct ContentView: View {


    var body: some View {


        TabView {


            ExercisesView()
                .tabItem {


                    Label(
                        "Ejercicios",
                        systemImage: "dumbbell.fill"
                    )
                }


            RoutineView()
                .tabItem {


                    Label(
                        "Mi rutina",
                        systemImage: "list.bullet.clipboard.fill"
                    )
                }
        }
        .tint(GymTheme.blue)
    }
}


#Preview {
    ContentView()
}
