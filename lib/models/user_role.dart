enum UserRole { admin, student }

class AppSession {
  // Mặc định ban đầu là student
  static UserRole currentUserRole = UserRole.student;
}