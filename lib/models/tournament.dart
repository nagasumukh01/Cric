class Tournament {
  final String id;
  final String name;
  final String description;
  final DateTime startDate;
  final DateTime endDate;
  final String format; // League, Knockout, Round Robin
  final List<String> teamIds;
  final List<String> matchIds;
  final String status; // Upcoming, Live, Completed
  final String organizerId;
  final String venue;
  final String prizePool;
  final Map<String, dynamic> rules;
  final DateTime createdAt;

  Tournament({
    required this.id,
    required this.name,
    required this.description,
    required this.startDate,
    required this.endDate,
    required this.format,
    required this.teamIds,
    required this.matchIds,
    required this.status,
    required this.organizerId,
    required this.venue,
    required this.prizePool,
    required this.rules,
    required this.createdAt,
  });

  factory Tournament.fromJson(Map<String, dynamic> json) {
    return Tournament(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      startDate: DateTime.parse(json['startDate']),
      endDate: DateTime.parse(json['endDate']),
      format: json['format'],
      teamIds: List<String>.from(json['teamIds']),
      matchIds: List<String>.from(json['matchIds']),
      status: json['status'],
      organizerId: json['organizerId'],
      venue: json['venue'],
      prizePool: json['prizePool'],
      rules: json['rules'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'format': format,
      'teamIds': teamIds,
      'matchIds': matchIds,
      'status': status,
      'organizerId': organizerId,
      'venue': venue,
      'prizePool': prizePool,
      'rules': rules,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  Tournament copyWith({
    String? id,
    String? name,
    String? description,
    DateTime? startDate,
    DateTime? endDate,
    String? format,
    List<String>? teamIds,
    List<String>? matchIds,
    String? status,
    String? organizerId,
    String? venue,
    String? prizePool,
    Map<String, dynamic>? rules,
    DateTime? createdAt,
  }) {
    return Tournament(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      format: format ?? this.format,
      teamIds: teamIds ?? this.teamIds,
      matchIds: matchIds ?? this.matchIds,
      status: status ?? this.status,
      organizerId: organizerId ?? this.organizerId,
      venue: venue ?? this.venue,
      prizePool: prizePool ?? this.prizePool,
      rules: rules ?? this.rules,
      createdAt: createdAt ?? this.createdAt,
    );
  }
} 