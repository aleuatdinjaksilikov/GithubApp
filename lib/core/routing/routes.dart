
enum Routes{
  login('/login'),
  home('/home'),
  inbox('/inbox'),
  explore('/explore'),
  profile('/profile'),
  repository('repository');

  final String path;
  const Routes(this.path);
}