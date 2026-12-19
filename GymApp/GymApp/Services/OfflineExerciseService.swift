import Foundation


struct OfflineExerciseService {


    func fetchExercises(
        category: ExerciseCategory
    ) throws -> [Exercise] {


        let fileName: String


        switch category {
        case .chest:
            fileName = "chest"
        case .back:
            fileName = "back"
        case .legs:
            fileName = "legs"
        case .arms:
            fileName = "arms"
        case .shoulders:
            fileName = "shoulders"
        case .abs:
            fileName = "abs"
        case .cardio:
            fileName = "cardio"
        case .calves:
            fileName = "calves"
        }


        guard let url = Bundle.main.url(
            forResource: fileName,
            withExtension: "json",
            subdirectory: "WgerData"
        ) ?? Bundle.main.url(
            forResource: fileName,
            withExtension: "json"
        ) else {
            throw OfflineError.fileNotFound
        }


        let data = try Data(contentsOf: url)


        let decoded = try JSONDecoder().decode(
            ExerciseInfoResponse.self,
            from: data
        )


        return decoded.results.compactMap {
            $0.toExercise()
        }
    }
}


enum OfflineError: LocalizedError {


    case fileNotFound


    var errorDescription: String? {
        switch self {
        case .fileNotFound:
            return "No se encontró el archivo de ejercicios."
        }
    }
}
