import Foundation
import Observation
import FirebaseFirestore


@MainActor
@Observable
final class RoutineListViewModel {


    var items: [RoutineItem] = []
    var isLoading = true
    var errorMessage: String?


    private var listener: ListenerRegistration?


    func startListening() {


        guard listener == nil else {
            return
        }


        isLoading = true
        errorMessage = nil


        listener = Firestore.firestore()
            .collection("routine")
            .order(by: "addedAt", descending: true)
            .addSnapshotListener { [weak self] snapshot, error in


                Task { @MainActor in


                    guard let self = self else {
                        return
                    }


                    self.isLoading = false


                    if let error = error {
                        self.errorMessage = error.localizedDescription
                        return
                    }


                    do {
                        self.items = try snapshot?.documents.map {
                            try $0.data(as: RoutineItem.self)
                        } ?? []


                        self.errorMessage = nil


                    } catch {
                        self.errorMessage = error.localizedDescription
                    }
                }
            }
    }


    func stopListening() {
        listener?.remove()
        listener = nil
    }
}
