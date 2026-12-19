import Foundation
import Observation
import FirebaseFirestore


@MainActor
@Observable
final class RoutineViewModel {


    var isSaved = false
    var isSaving = false
    var isChecking = true
    var errorMessage: String?


    private var collection: CollectionReference {
        Firestore.firestore().collection("routine")
    }


    func checkExercise(_ exercise: Exercise) async {


        isChecking = true
        errorMessage = nil


        defer {
            isChecking = false
        }


        do {
            let snapshot = try await collection
                .whereField("exerciseId", isEqualTo: exercise.id)
                .limit(to: 1)
                .getDocuments(source: .server)


            isSaved = !snapshot.documents.isEmpty


        } catch {
            errorMessage = error.localizedDescription
        }
    }


    func addExercise(_ exercise: Exercise) async {


        guard !isSaved, !isSaving, !isChecking else {
            return
        }


        isSaving = true
        errorMessage = nil


        defer {
            isSaving = false
        }


        do {
            let snapshot = try await collection
                .whereField("exerciseId", isEqualTo: exercise.id)
                .limit(to: 1)
                .getDocuments(source: .server)


            if !snapshot.documents.isEmpty {
                isSaved = true
                return
            }


            let item = RoutineItem(
                exerciseId: exercise.id,
                name: exercise.name,
                category: exercise.category,
                imageURL: exercise.imageURL?.absoluteString,
                addedAt: Date()
            )


            try await withCheckedThrowingContinuation {
                (continuation: CheckedContinuation<Void, Error>) in


                do {
                    _ = try collection.addDocument(from: item) { error in
                        if let error = error {
                            continuation.resume(throwing: error)
                        } else {
                            continuation.resume(returning: ())
                        }
                    }
                } catch {
                    continuation.resume(throwing: error)
                }
            }


            isSaved = true


        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
