class Ball {
  final String id;
  final int overNumber;
  final int ballNumber;
  final String batsmanId;
  final String bowlerId;
  final String nonStrikerId;
  final int runs;
  final String ballType; // Normal, Wide, No-ball, Bye, Leg-bye
  final String wicketType; // Bowled, Caught, LBW, Run-out, Stumped, etc.
  final String wicketPlayerId; // Who got out
  final String fielderId; // Who took the catch/run-out
  final String commentary;
  final bool isExtra;
  final int extraRuns;
  final String extraType; // Wide, No-ball, Bye, Leg-bye
  final DateTime timestamp;

  Ball({
    required this.id,
    required this.overNumber,
    required this.ballNumber,
    required this.batsmanId,
    required this.bowlerId,
    required this.nonStrikerId,
    required this.runs,
    required this.ballType,
    required this.wicketType,
    required this.wicketPlayerId,
    required this.fielderId,
    required this.commentary,
    required this.isExtra,
    required this.extraRuns,
    required this.extraType,
    required this.timestamp,
  });

  factory Ball.fromJson(Map<String, dynamic> json) {
    return Ball(
      id: json['id'],
      overNumber: json['overNumber'],
      ballNumber: json['ballNumber'],
      batsmanId: json['batsmanId'],
      bowlerId: json['bowlerId'],
      nonStrikerId: json['nonStrikerId'],
      runs: json['runs'],
      ballType: json['ballType'],
      wicketType: json['wicketType'],
      wicketPlayerId: json['wicketPlayerId'],
      fielderId: json['fielderId'],
      commentary: json['commentary'],
      isExtra: json['isExtra'],
      extraRuns: json['extraRuns'],
      extraType: json['extraType'],
      timestamp: DateTime.parse(json['timestamp']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'overNumber': overNumber,
      'ballNumber': ballNumber,
      'batsmanId': batsmanId,
      'ballType': ballType,
      'bowlerId': bowlerId,
      'nonStrikerId': nonStrikerId,
      'runs': runs,
      'wicketType': wicketType,
      'wicketPlayerId': wicketPlayerId,
      'fielderId': fielderId,
      'commentary': commentary,
      'isExtra': isExtra,
      'extraRuns': extraRuns,
      'extraType': extraType,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  Ball copyWith({
    String? id,
    int? overNumber,
    int? ballNumber,
    String? batsmanId,
    String? bowlerId,
    String? nonStrikerId,
    int? runs,
    String? ballType,
    String? wicketType,
    String? wicketPlayerId,
    String? fielderId,
    String? commentary,
    bool? isExtra,
    int? extraRuns,
    String? extraType,
    DateTime? timestamp,
  }) {
    return Ball(
      id: id ?? this.id,
      overNumber: overNumber ?? this.overNumber,
      ballNumber: ballNumber ?? this.ballNumber,
      batsmanId: batsmanId ?? this.batsmanId,
      bowlerId: bowlerId ?? this.bowlerId,
      nonStrikerId: nonStrikerId ?? this.nonStrikerId,
      runs: runs ?? this.runs,
      ballType: ballType ?? this.ballType,
      wicketType: wicketType ?? this.wicketType,
      wicketPlayerId: wicketPlayerId ?? this.wicketPlayerId,
      fielderId: fielderId ?? this.fielderId,
      commentary: commentary ?? this.commentary,
      isExtra: isExtra ?? this.isExtra,
      extraRuns: extraRuns ?? this.extraRuns,
      extraType: extraType ?? this.extraType,
      timestamp: timestamp ?? this.timestamp,
    );
  }
} 