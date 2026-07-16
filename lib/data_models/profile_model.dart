class ProfileModel {
  final String name;
  final String imageUrl;

  final int consistency;
  bool darkMode;
  bool notifications;
  bool sound;

  ProfileModel({
    required this.name,
    required this.imageUrl,

    required this.consistency,
    this.darkMode = true,
    this.notifications = true,
    this.sound = false,
  });
}
