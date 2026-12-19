import Foundation
import Observation


@MainActor
@Observable
final class ExercisesViewModel {


    enum State {
        case loading
        case loaded([Exercise])
        case error(String)
    }


    var state: State = .loading
    var selectedCategory: ExerciseCategory = .chest
    var isOffline = false


    private let service = ExerciseAPIService()
    private let offlineService = OfflineExerciseService()


    func loadExercises() async {


        let category = selectedCategory


        state = .loading
        isOffline = false


        do {


            let exercises = try await service.fetchExercises(
                category: category
            )


            guard !Task.isCancelled,
                  category == selectedCategory else {
                return
            }


            state = .loaded(exercises)


        } catch {


            guard !Task.isCancelled,
                  category == selectedCategory else {
                return
            }


            let apiMessage = error.localizedDescription


            do {


                let exercises = try offlineService.fetchExercises(
                    category: category
                )


                isOffline = true
                state = .loaded(exercises)


            } catch {


                state = .error(
                    "\(apiMessage) Respaldo local: \(error.localizedDescription)"
                )
            }
        }
    }
}
