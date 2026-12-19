import Foundation
import FirebaseFirestore


struct RoutineItem: Identifiable, Codable {


    @DocumentID var id: String?


    let exerciseId: Int
    let name: String
    let category: String
    let imageURL: String?
    let addedAt: Date
}
