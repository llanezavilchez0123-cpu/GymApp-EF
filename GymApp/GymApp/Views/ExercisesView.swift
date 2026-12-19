import SwiftUI


struct ExercisesView: View {


    @State private var viewModel = ExercisesViewModel()


    var body: some View {


        NavigationStack {


            VStack(spacing: 16) {


                header


                categories


                if viewModel.isOffline {
                    offlineBanner
                }


                switch viewModel.state {


                case .loading:


                    Spacer()


                    ProgressView("Cargando ejercicios...")
                        .tint(GymTheme.blue)


                    Spacer()


                case .loaded(let exercises):


                    if exercises.isEmpty {


                        Spacer()


                        ContentUnavailableView(
                            "No hay ejercicios",
                            systemImage: "dumbbell",
                            description: Text(
                                "Selecciona otra categoría."
                            )
                        )


                        Spacer()


                    } else {


                        ScrollView {


                            LazyVStack(spacing: 12) {


                                HStack {


                                    Text("Explora ejercicios")
                                        .font(.headline)


                                    Spacer()


                                    Text("\(exercises.count) ejercicios")
                                        .font(.caption)
                                        .foregroundStyle(.secondary)
                                }


                                ForEach(exercises) { exercise in


                                    NavigationLink {


                                        ExerciseDetailView(
                                            exercise: exercise
                                        )


                                    } label: {


                                        exerciseCard(exercise)
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                            .padding(.horizontal)
                            .padding(.bottom, 20)
                        }
                        .scrollIndicators(.hidden)
                    }


                case .error(let message):


                    Spacer()


                    VStack(spacing: 18) {


                        Image(systemName: "wifi.exclamationmark")
                            .font(.system(size: 45))
                            .foregroundStyle(GymTheme.blue)


                        Text("No se pudieron cargar los ejercicios")
                            .font(.headline)
                            .multilineTextAlignment(.center)


                        Text(message)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)


                        Button {


                            Task {
                                await viewModel.loadExercises()
                            }


                        } label: {


                            Label(
                                "Reintentar",
                                systemImage: "arrow.clockwise"
                            )
                            .padding(6)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(GymTheme.blue)
                    }
                    .padding(25)


                    Spacer()
                }
            }
            .padding(.top, 8)
            .background(GymTheme.background)
            .navigationTitle("Ejercicios")
            .navigationBarTitleDisplayMode(.inline)
            .task(id: viewModel.selectedCategory) {
                await viewModel.loadExercises()
            }
        }
        .tint(GymTheme.blue)
    }


    // MARK: - Encabezado


    private var header: some View {


        HStack {


            VStack(alignment: .leading, spacing: 8) {


                Text("GYM APP")
                    .font(.caption.bold())
                    .tracking(3)
                    .foregroundStyle(.cyan)


                Text("Entrena mejor.")
                    .font(.system(
                        size: 27,
                        weight: .bold
                    ))
                    .foregroundStyle(.white)


                Text("Construye tu rutina personal")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.7))
            }


            Spacer()


            Image(systemName: "dumbbell.fill")
                .font(.system(size: 42))
                .foregroundStyle(.cyan)
                .rotationEffect(.degrees(-20))
        }
        .padding(22)
        .background {


            RoundedRectangle(cornerRadius: 22)
                .fill(
                    LinearGradient(
                        colors: [
                            GymTheme.navy,
                            GymTheme.blue
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        }
        .padding(.horizontal)
    }


    // MARK: - Categorías


    private var categories: some View {


        VStack(alignment: .leading, spacing: 10) {


            Text("Grupos musculares")
                .font(.headline)
                .padding(.horizontal)


            ScrollView(.horizontal, showsIndicators: false) {


                HStack(spacing: 8) {


                    ForEach(ExerciseCategory.allCases) { category in


                        Button {


                            withAnimation(.easeInOut(duration: 0.2)) {
                                viewModel.selectedCategory = category
                            }


                        } label: {


                            HStack(spacing: 6) {


                                Image(
                                    systemName: categoryIcon(category)
                                )


                                Text(category.title)
                            }
                            .font(.subheadline.weight(.semibold))
                            .padding(.horizontal, 15)
                            .padding(.vertical, 11)
                            .foregroundStyle(
                                viewModel.selectedCategory == category
                                ? Color.white
                                : Color.primary
                            )
                            .background(
                                viewModel.selectedCategory == category
                                ? GymTheme.blue
                                : GymTheme.card
                            )
                            .clipShape(Capsule())
                        }
                        .buttonStyle(.plain)
                        .accessibilityAddTraits(
                            viewModel.selectedCategory == category
                            ? .isSelected
                            : []
                        )
                    }
                }
                .padding(.horizontal)
            }
        }
    }


    // MARK: - Iconos por categoría


    private func categoryIcon(
        _ category: ExerciseCategory
    ) -> String {


        switch category {


        case .chest:
            return "dumbbell.fill"


        case .back:
            return "figure.strengthtraining.traditional"


        case .legs:
            return "figure.walk"


        case .arms:
            return "dumbbell"


        case .shoulders:
            return "figure.arms.open"


        case .abs:
            return "figure.core.training"


        case .cardio:
            return "heart.fill"


        case .calves:
            return "figure.run"
        }
    }


    // MARK: - Indicador offline


    private var offlineBanner: some View {


        HStack(spacing: 10) {


            Image(systemName: "wifi.slash")
                .font(.title3)
                .foregroundStyle(.orange)


            VStack(alignment: .leading, spacing: 4) {


                Text("Modo offline")
                    .font(.subheadline.bold())


                Text("Mostrando ejercicios descargados")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }


            Spacer()


            Button("Reintentar") {


                Task {
                    await viewModel.loadExercises()
                }
            }
            .font(.caption.bold())
            .foregroundStyle(GymTheme.blue)
        }
        .padding(12)
        .background(Color.orange.opacity(0.12))
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .padding(.horizontal)
    }


    // MARK: - Tarjeta de ejercicio


    private func exerciseCard(
        _ exercise: Exercise
    ) -> some View {


        HStack(spacing: 14) {


            AsyncImage(url: exercise.imageURL) { phase in


                if let image = phase.image {


                    image
                        .resizable()
                        .scaledToFit()


                } else {


                    Image(systemName: "dumbbell.fill")
                        .font(.system(size: 27))
                        .foregroundStyle(GymTheme.blue)
                }
            }
            .frame(width: 72, height: 72)
            .background(GymTheme.blue.opacity(0.09))
            .clipShape(RoundedRectangle(cornerRadius: 15))


            VStack(alignment: .leading, spacing: 7) {


                Text(exercise.name)
                    .font(.headline)
                    .foregroundStyle(.primary)


                Text(exercise.category)
                    .font(.caption.weight(.medium))
                    .foregroundStyle(GymTheme.blue)
                    .padding(.horizontal, 9)
                    .padding(.vertical, 5)
                    .background(GymTheme.blue.opacity(0.09))
                    .clipShape(Capsule())
            }


            Spacer()


            Image(systemName: "chevron.right")
                .font(.caption.bold())
                .foregroundStyle(.secondary)
        }
        .padding(12)
        .background(GymTheme.card)
        .clipShape(RoundedRectangle(cornerRadius: 18))
        .shadow(
            color: .black.opacity(0.04),
            radius: 5,
            x: 0,
            y: 3
        )
    }
}


#Preview {
    ExercisesView()
}
