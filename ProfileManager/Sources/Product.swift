import Foundation
import UIKit
enum UserProfileError: Error {
case userNotFound
case invalidDetails
}
protocol User {
var id: String { get }
var name: String { get }
var placeholderAvatar: UIImage { get }
func fetchAvatar(completion: @escaping (UIImage?) -> Void)
}
protocol UserProfileDelegate: AnyObject {

None
func didUpdateProfiles()
func didUpdateProfileImage(for userId: String)
}
struct UIImage: Equatable {}