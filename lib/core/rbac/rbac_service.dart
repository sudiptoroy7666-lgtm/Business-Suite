class RbacService {
  final List<String> _permissions;
  RbacService(this._permissions);

  bool can(String permission) => _permissions.contains(permission);
}