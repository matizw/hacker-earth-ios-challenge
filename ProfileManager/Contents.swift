class UserProfileManager {
private var users: [User]
private var profiles: [String: [String: Any]]
private var profileImages: [String: UIImage]
weak var delegate: UserProfileDelegate?
init(users: [User]) {
self.users = users
self.profiles = [:]
self.profileImages = users.reduce(into: [:]) { $0[$1.id]= $1.placeholderAvatar }
}
func updateUserProfile(user: User, details: [String: Any])
throws {

// Implement profile update logic
// Raise errors for invalid details or missing users
// Notify delegate after update
}
func fetchProfileImage(for user: User) {
// Asynchronously fetch the avatar image
// Use placeholderAvatar if image fetch fails
// Update profileImages and notify delegate
}

func deleteProfile(userId: String) throws {
// Remove a user profile and notify delegate
}
}