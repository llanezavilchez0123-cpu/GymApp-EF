import SwiftUI


struct ExerciseDetailView: View {


    let exercise: Exercise


    @State private var viewModel = RoutineViewModel()


    var body: some View {


        ScrollView {


            VStack(alignment: .leading, spacing: 20) {


                exerciseImage


                exerciseTitle


                musclesSection


                descriptionSection


                saveButton


                if let message = viewModel.errorMessage {


                    Label(
                        message,
                        systemImage: "exclamationmark.circle"
                    )
                    .font(.footnote)
                    .foregroundStyle(.red)
                    .padding(12)
                    .frame(
                        maxWidth: .infinity,
                        alignment: .leading
                    )
                    .background(Color.red.opacity(0.08))
                    .clipShape(
                        RoundedRectangle(cornerRadius: 12)
                    )
                }
            }
            .padding()
            .padding(.bottom, 15)
        }
        .scrollIndicators(.hidden)
        .background(GymTheme.background)
        .navigationTitle("Detalle")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await viewModel.checkExercise(exercise)
        }
    }


    // MARK: - Imagen principal


    private var exerciseImage: some View {


        ZStack(alignment: .topLeading) {


            RoundedRectangle(cornerRadius: 24)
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


            AsyncImage(url: exercise.imageURL) { phase in


                if let image = phase.image {


                    image
                        .resizable()
                        .scaledToFit()
                        .padding(15)


                } else {


                    VStack(spacing: 15) {


                        Image(systemName: "dumbbell.fill")
                            .font(.system(size: 75))
                            .foregroundStyle(.white.opacity(0.9))


                        Text("GYM APP")
                            .font(.caption.bold())
                            .tracking(4)
                            .foregroundStyle(.white.opacity(0.6))
                    }
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: 230)


            Label(
                "ENTRENAMIENTO",
                systemImage: "bolt.fill"
            )
            .font(.caption2.bold())
            .foregroundStyle(.white)
            .padding(9)
            .background(.white.opacity(0.15))
            .clipShape(Capsule())
            .padding(14)
        }
        .frame(height: 230)
        .clipShape(RoundedRectangle(cornerRadius: 24))
    }


    // MARK: - Nombre y categoría


    private var exerciseTitle: some View {


        VStack(alignment: .leading, spacing: 12) {


            Text(exercise.name)
                .font(.system(
                    size: 30,
                    weight: .bold
                ))
                .foregroundStyle(.primary)


            Label(
                exercise.category,
                systemImage: "figure.strengthtraining.traditional"
            )
            .font(.subheadline.weight(.semibold))
            .foregroundStyle(GymTheme.blue)
            .padding(.horizontal, 13)
            .padding(.vertical, 8)
            .background(GymTheme.blue.opacity(0.1))
            .clipShape(Capsule())
        }
    }


    // MARK: - Músculos


    private var musclesSection: some View {


        VStack(alignment: .leading, spacing: 15) {


            Label(
                "Músculos trabajados",
                systemImage: "figure.strengthtraining.traditional"
            )
            .font(.headline)
            .foregroundStyle(GymTheme.blue)


            if exercise.muscles.isEmpty {


                Text("No especificados")
                    .foregroundStyle(.secondary)


            } else {


                LazyVGrid(
                    columns: [
                        GridItem(.adaptive(minimum: 95))
                    ],
                    alignment: .leading,
                    spacing: 8
                ) {


                    ForEach(
                        Array(exercise.muscles.enumerated()),
                        id: \.offset
                    ) { entry in


                        Text(entry.element)
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(GymTheme.blue)
                            .frame(maxWidth: .infinity)
                            .padding(10)
                            .background(
                                GymTheme.blue.opacity(0.09)
                            )
                            .clipShape(
                                RoundedRectangle(cornerRadius: 10)
                            )
                    }
                }
            }
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(GymTheme.card)
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }


    // MARK: - Descripción


    private var descriptionSection: some View {


        VStack(alignment: .leading, spacing: 14) {


            Label(
                "Descripción del ejercicio",
                systemImage: "text.alignleft"
            )
            .font(.headline)
            .foregroundStyle(GymTheme.blue)


            Text(
                exercise.summary.isEmpty
                ? "No hay una descripción disponible."
                : exercise.summary
            )
            .font(.body)
            .lineSpacing(6)
            .foregroundStyle(.primary)
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(GymTheme.card)
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }


    // MARK: - Guardar en Firebase


    private var saveButton: some View {


        Button {


            Task {
                await viewModel.addExercise(exercise)
            }


        } label: {


            HStack(spacing: 10) {


                if viewModel.isChecking {


                    ProgressView()
                        .tint(.white)


                    Text("Comprobando...")


                } else if viewModel.isSaving {


                    ProgressView()
                        .tint(.white)


                    Text("Guardando...")


                } else if viewModel.isSaved {


                    Label(
                        "En mi rutina",
                        systemImage: "checkmark.circle.fill"
                    )


                } else {


                    Label(
                        "Agregar a mi rutina",
                        systemImage: "plus.circle.fill"
                    )
                }
            }
            .font(.headline)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 18)
            .background(
                viewModel.isSaved
                ? GymTheme.green
                : GymTheme.blue
            )
            .clipShape(RoundedRectangle(cornerRadius: 16))
        }
        .buttonStyle(.plain)
        .disabled(
            viewModel.isSaved ||
            viewModel.isSaving ||
            viewModel.isChecking
        )
        .opacity(
            viewModel.isSaving || viewModel.isChecking
            ? 0.7
            : 1
        )
    }
}


#Preview {


    NavigationStack {


        ExerciseDetailView(
            exercise: SampleExercises.all[0]
        )
    }
}
