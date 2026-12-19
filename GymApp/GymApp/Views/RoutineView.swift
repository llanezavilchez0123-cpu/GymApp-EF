import SwiftUI


struct RoutineView: View {


    @State private var viewModel = RoutineListViewModel()


    var body: some View {


        NavigationStack {


            ScrollView {


                VStack(alignment: .leading, spacing: 20) {


                    summaryCard


                    HStack {


                        Text("Mis ejercicios")
                            .font(.title3.bold())


                        Spacer()


                        Text("\(viewModel.items.count) guardados")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }


                    if viewModel.isLoading {


                        loadingView


                    } else if let message = viewModel.errorMessage {


                        errorView(message)


                    } else if viewModel.items.isEmpty {


                        ContentUnavailableView(
                            "Tu rutina está vacía",
                            systemImage: "dumbbell",
                            description: Text(
                                "Agrega ejercicios para comenzar tu entrenamiento."
                            )
                        )
                        .padding(.vertical, 35)


                    } else {


                        LazyVStack(spacing: 12) {


                            ForEach(viewModel.items) { item in


                                routineCard(item)
                            }
                        }
                    }
                }
                .padding()
                .padding(.bottom, 20)
            }
            .scrollIndicators(.hidden)
            .background(GymTheme.background)
            .navigationTitle("Mi rutina")
            .onAppear {
                viewModel.startListening()
            }
            .onDisappear {
                viewModel.stopListening()
            }
        }
        .tint(GymTheme.blue)
    }


    // MARK: - Estado de carga


    private var loadingView: some View {


        VStack(spacing: 15) {


            ProgressView()
                .controlSize(.large)
                .tint(GymTheme.blue)


            Text("Cargando tu rutina...")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 50)
    }


    // MARK: - Estado de error


    private func errorView(_ message: String) -> some View {


        VStack(spacing: 16) {


            Image(systemName: "exclamationmark.triangle.fill")
                .font(.system(size: 42))
                .foregroundStyle(.orange)


            Text("No se pudo cargar tu rutina")
                .font(.headline)


            Text(message)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)


            Button {


                viewModel.stopListening()
                viewModel.startListening()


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
        .frame(maxWidth: .infinity)
        .padding(25)
        .background(GymTheme.card)
        .clipShape(RoundedRectangle(cornerRadius: 20))
    }


    // MARK: - Resumen de rutina


    private var summaryCard: some View {


        VStack(alignment: .leading, spacing: 18) {


            HStack {


                VStack(alignment: .leading, spacing: 7) {


                    Text("TU ENTRENAMIENTO")
                        .font(.caption.bold())
                        .tracking(2)
                        .foregroundStyle(.cyan)


                    Text("Cada esfuerzo cuenta.")
                        .font(.title2.bold())
                        .foregroundStyle(.white)
                }


                Spacer()


                Image(systemName: "trophy.fill")
                    .font(.system(size: 35))
                    .foregroundStyle(.yellow)
            }


            HStack(spacing: 12) {


                statisticCard(
                    value: "\(viewModel.items.count)",
                    title: "Ejercicios",
                    icon: "dumbbell.fill"
                )


                statisticCard(
                    value: "\(Set(viewModel.items.map { $0.category }).count)",
                    title: "Grupos musculares",
                    icon: "figure.strengthtraining.traditional"
                )
            }


            Label(
                "Rutina personal",
                systemImage: "checkmark.seal.fill"
            )
            .font(.caption.weight(.medium))
            .foregroundStyle(.white.opacity(0.8))
        }
        .padding(20)
        .background {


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
        }
    }


    // MARK: - Estadísticas


    private func statisticCard(
        value: String,
        title: String,
        icon: String
    ) -> some View {


        VStack(alignment: .leading, spacing: 8) {


            Image(systemName: icon)
                .font(.title3)
                .foregroundStyle(.cyan)


            Text(value)
                .font(.system(size: 30, weight: .bold))
                .foregroundStyle(.white)


            Text(title)
                .font(.caption)
                .foregroundStyle(.white.opacity(0.8))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(14)
        .background(.white.opacity(0.12))
        .clipShape(RoundedRectangle(cornerRadius: 15))
    }


    // MARK: - Tarjeta de ejercicio


    private func routineCard(
        _ item: RoutineItem
    ) -> some View {


        HStack(spacing: 13) {


            AsyncImage(
                url: item.imageURL.flatMap {
                    URL(string: $0)
                }
            ) { phase in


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
            .frame(width: 65, height: 65)
            .background(GymTheme.blue.opacity(0.09))
            .clipShape(RoundedRectangle(cornerRadius: 14))


            VStack(alignment: .leading, spacing: 7) {


                Text(item.name)
                    .font(.headline)


                Text(item.category)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(GymTheme.blue)


                Label {


                    Text(
                        item.addedAt.formatted(
                            .dateTime
                                .day()
                                .month(.abbreviated)
                                .year()
                                .hour()
                                .minute()
                                .locale(
                                    Locale(identifier: "es_PE")
                                )
                        )
                    )


                } icon: {


                    Image(systemName: "calendar")
                }
                .font(.caption2)
                .foregroundStyle(.secondary)
            }


            Spacer()


            Image(systemName: "checkmark.circle.fill")
                .font(.title2)
                .foregroundStyle(GymTheme.green)
        }
        .padding(13)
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
