class Player {
  final String id;
  final String name;
  final String teamId;
  final String role; // Batsman, Bowler, All-rounder, Wicket-keeper
  final String battingStyle; // Right-handed, Left-handed
  final String bowlingStyle; // Fast, Medium, Spin, etc.
  final String imageUrl;
  final DateTime dateOfBirth;
  final String city;
  final Map<String, dynamic> stats;

  Player({
    required this.id,
    required this.name,
    required this.teamId,
    required this.role,
    required this.battingStyle,
    required this.bowlingStyle,
    required this.imageUrl,
    required this.dateOfBirth,
    required this.city,
    required this.stats,
  });

  factory Player.fromJson(Map<String, dynamic> json) {
    return Player(
      id: json['id'],
      name: json['name'],
      teamId: json['teamId'],
      role: json['role'],
      battingStyle: json['battingStyle'],
      bowlingStyle: json['bowlingStyle'],
      imageUrl: json['imageUrl'],
      dateOfBirth: DateTime.parse(json['dateOfBirth']),
      city: json['city'],
      stats: json['stats'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'teamId': teamId,
      'role': role,
      'battingStyle': battingStyle,
      'bowlingStyle': bowlingStyle,
      'imageUrl': imageUrl,
      'dateOfBirth': dateOfBirth.toIso8601String(),
      'city': city,
      'stats': stats,
    };
  }

  Player copyWith({
    String? id,
    String? name,
    String? teamId,
    String? role,
    String? battingStyle,
    String? bowlingStyle,
    String? imageUrl,
    DateTime? dateOfBirth,
    String? city,
    Map<String, dynamic>? stats,
  }) {
    return Player(
      id: id ?? this.id,
      name: name ?? this.name,
      teamId: teamId ?? this.teamId,
      role: role ?? this.role,
      battingStyle: battingStyle ?? this.battingStyle,
      bowlingStyle: bowlingStyle ?? this.bowlingStyle,
      imageUrl: imageUrl ?? this.imageUrl,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      city: city ?? this.city,
      stats: stats ?? this.stats,
    );
  }
} 