enum UserRole {
  citizen,
  lawyer,
  student;

  String get displayName {
    switch (this) {
      case UserRole.citizen:
        return 'Citizen';
      case UserRole.lawyer:
        return 'Lawyer';
      case UserRole.student:
        return 'Student';
    }
  }
}
