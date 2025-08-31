class Team {
  final String id;
  final String name;
  final String city;
  final String captainId;
  final String coachName;
  final String logoUrl;
  final List<String> playerIds;
  final Map<String, dynamic> stats;
  final DateTime foundedDate;
  final String? venue;

  Team({
    required this.id,
    required this.name,
    required this.city,
    required this.captainId,
    required this.coachName,
    required this.logoUrl,
    required this.playerIds,
    required this.stats,
    required this.foundedDate,
    this.venue,
  });

  factory Team.fromJson(Map<String, dynamic> json) {
    return Team(
      id: json['id'],
      name: json['name'],
      city: json['city'],
      captainId: json['captainId'],
      coachName: json['coachName'],
      logoUrl: json['logoUrl'],
      playerIds: List<String>.from(json['playerIds']),
      stats: json['stats'],
      foundedDate: DateTime.parse(json['foundedDate']),
      venue: json['venue'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'city': city,
      'captainId': captainId,
      'coachName': coachName,
      'logoUrl': logoUrl,
      'playerIds': playerIds,
      'stats': stats,
      'foundedDate': foundedDate.toIso8601String(),
      'venue': venue,
    };
  }

  Team copyWith({
    String? id,
    String? name,
    String? city,
    String? captainId,
    String? coachName,
    String? logoUrl,
    List<String>? playerIds,
    Map<String, dynamic>? stats,
    DateTime? foundedDate,
    String? venue,
  }) {
    return Team(
      id: id ?? this.id,
      name: name ?? this.name,
      city: city ?? this.city,
      captainId: captainId ?? this.captainId,
      coachName: coachName ?? this.coachName,
      logoUrl: logoUrl ?? this.logoUrl,
      playerIds: playerIds ?? this.playerIds,
      stats: stats ?? this.stats,
      foundedDate: foundedDate ?? this.foundedDate,
      venue: venue ?? this.venue,
    );
  }
} 