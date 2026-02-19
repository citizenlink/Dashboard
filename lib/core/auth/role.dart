enum UserRole {
  leader,
  officeStaff,
  localLeader,
  citizen,
}

extension UserRoleX on UserRole {
  String get dbValue => switch (this) {
        UserRole.leader => 'leader',
        UserRole.officeStaff => 'office_staff',
        UserRole.localLeader => 'local_leader',
        UserRole.citizen => 'citizen',
      };
}
