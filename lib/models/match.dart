import 'ball.dart';
import 'player.dart';

class Match {
  final String id;
  final String team1Id;
  final String team2Id;
  final String venue;
  final DateTime matchDate;
  final String matchType; // T20, ODI, Test, Local
  final int totalOvers;
  final String tossWinner;
  final String tossDecision; // Bat, Bowl
  final String currentInnings; // 1st, 2nd
  final int currentOver;
  final int currentBall;
  final String battingTeamId;
  final String bowlingTeamId;
  final List<Ball> balls;
  final Map<String, dynamic> team1Score;
  final Map<String, dynamic> team2Score;
  final String status; // Upcoming, Live, Completed, Cancelled
  final String result;
  final List<String> highlights;
  final DateTime createdAt;

  Match({
    required this.id,
    required this.team1Id,
    required this.team2Id,
    required this.venue,
    required this.matchDate,
    required this.matchType,
    required this.totalOvers,
    required this.tossWinner,
    required this.tossDecision,
    required this.currentInnings,
    required this.currentOver,
    required this.currentBall,
    required this.battingTeamId,
    required this.bowlingTeamId,
    required this.balls,
    required this.team1Score,
    required this.team2Score,
    required this.status,
    required this.result,
    required this.highlights,
    required this.createdAt,
  });

  factory Match.fromJson(Map<String, dynamic> json) {
    return Match(
      id: json['id'],
      team1Id: json['team1Id'],
      team2Id: json['team2Id'],
      venue: json['venue'],
      matchDate: DateTime.parse(json['matchDate']),
      matchType: json['matchType'],
      totalOvers: json['totalOvers'],
      tossWinner: json['tossWinner'],
      tossDecision: json['tossDecision'],
      currentInnings: json['currentInnings'],
      currentOver: json['currentOver'],
      currentBall: json['currentBall'],
      battingTeamId: json['battingTeamId'],
      bowlingTeamId: json['bowlingTeamId'],
      balls: (json['balls'] as List).map((ball) => Ball.fromJson(ball)).toList(),
      team1Score: json['team1Score'],
      team2Score: json['team2Score'],
      status: json['status'],
      result: json['result'],
      highlights: List<String>.from(json['highlights']),
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'team1Id': team1Id,
      'team2Id': team2Id,
      'venue': venue,
      'matchDate': matchDate.toIso8601String(),
      'matchType': matchType,
      'totalOvers': totalOvers,
      'tossWinner': tossWinner,
      'tossDecision': tossDecision,
      'currentInnings': currentInnings,
      'currentOver': currentOver,
      'currentBall': currentBall,
      'battingTeamId': battingTeamId,
      'bowlingTeamId': bowlingTeamId,
      'balls': balls.map((ball) => ball.toJson()).toList(),
      'team1Score': team1Score,
      'team2Score': team2Score,
      'status': status,
      'result': result,
      'highlights': highlights,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  Match copyWith({
    String? id,
    String? team1Id,
    String? team2Id,
    String? venue,
    DateTime? matchDate,
    String? matchType,
    int? totalOvers,
    String? tossWinner,
    String? tossDecision,
    String? currentInnings,
    int? currentOver,
    int? currentBall,
    String? battingTeamId,
    String? bowlingTeamId,
    List<Ball>? balls,
    Map<String, dynamic>? team1Score,
    Map<String, dynamic>? team2Score,
    String? status,
    String? result,
    List<String>? highlights,
    DateTime? createdAt,
  }) {
    return Match(
      id: id ?? this.id,
      team1Id: team1Id ?? this.team1Id,
      team2Id: team2Id ?? this.team2Id,
      venue: venue ?? this.venue,
      matchDate: matchDate ?? this.matchDate,
      matchType: matchType ?? this.matchType,
      totalOvers: totalOvers ?? this.totalOvers,
      tossWinner: tossWinner ?? this.tossWinner,
      tossDecision: tossDecision ?? this.tossDecision,
      currentInnings: currentInnings ?? this.currentInnings,
      currentOver: currentOver ?? this.currentOver,
      currentBall: currentBall ?? this.currentBall,
      battingTeamId: battingTeamId ?? this.battingTeamId,
      bowlingTeamId: bowlingTeamId ?? this.bowlingTeamId,
      balls: balls ?? this.balls,
      team1Score: team1Score ?? this.team1Score,
      team2Score: team2Score ?? this.team2Score,
      status: status ?? this.status,
      result: result ?? this.result,
      highlights: highlights ?? this.highlights,
      createdAt: createdAt ?? this.createdAt,
    );
  }
} 