import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:reva_cricket/models/player.dart';
import 'package:reva_cricket/models/team.dart';
import 'package:reva_cricket/models/match.dart';
import 'package:reva_cricket/models/tournament.dart';
import 'package:reva_cricket/models/ball.dart';
import 'package:flutter/foundation.dart';

class DatabaseService {
  static Database? _database;

  Future<Database> get database async {
    if (kIsWeb) {
      throw UnsupportedError('Database not supported on web');
    }
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    if (kIsWeb) {
      // For web, we'll use a simple in-memory approach
      throw UnsupportedError('Database not supported on web. Using local storage instead.');
    }
    String path = join(await getDatabasesPath(), 'reva_cricket.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDatabase,
    );
  }

  Future<void> _createDatabase(Database db, int version) async {
    // Teams table
    await db.execute('''
      CREATE TABLE teams (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        city TEXT NOT NULL,
        captainId TEXT NOT NULL,
        coachName TEXT NOT NULL,
        logoUrl TEXT NOT NULL,
        playerIds TEXT NOT NULL,
        stats TEXT NOT NULL,
        foundedDate TEXT NOT NULL,
        venue TEXT
      )
    ''');

    // Players table
    await db.execute('''
      CREATE TABLE players (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        teamId TEXT NOT NULL,
        role TEXT NOT NULL,
        battingStyle TEXT NOT NULL,
        bowlingStyle TEXT NOT NULL,
        imageUrl TEXT NOT NULL,
        dateOfBirth TEXT NOT NULL,
        city TEXT NOT NULL,
        stats TEXT NOT NULL
      )
    ''');

    // Matches table
    await db.execute('''
      CREATE TABLE matches (
        id TEXT PRIMARY KEY,
        team1Id TEXT NOT NULL,
        team2Id TEXT NOT NULL,
        venue TEXT NOT NULL,
        matchDate TEXT NOT NULL,
        matchType TEXT NOT NULL,
        totalOvers INTEGER NOT NULL,
        tossWinner TEXT NOT NULL,
        tossDecision TEXT NOT NULL,
        currentInnings TEXT NOT NULL,
        currentOver INTEGER NOT NULL,
        currentBall INTEGER NOT NULL,
        battingTeamId TEXT NOT NULL,
        bowlingTeamId TEXT NOT NULL,
        balls TEXT NOT NULL,
        team1Score TEXT NOT NULL,
        team2Score TEXT NOT NULL,
        status TEXT NOT NULL,
        result TEXT NOT NULL,
        highlights TEXT NOT NULL,
        createdAt TEXT NOT NULL
      )
    ''');

    // Tournaments table
    await db.execute('''
      CREATE TABLE tournaments (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        description TEXT NOT NULL,
        startDate TEXT NOT NULL,
        endDate TEXT NOT NULL,
        format TEXT NOT NULL,
        teamIds TEXT NOT NULL,
        matchIds TEXT NOT NULL,
        status TEXT NOT NULL,
        organizerId TEXT NOT NULL,
        venue TEXT NOT NULL,
        prizePool TEXT NOT NULL,
        rules TEXT NOT NULL,
        createdAt TEXT NOT NULL
      )
    ''');
  }

  Future<void> initializeDatabase() async {
    if (!kIsWeb) {
      await database;
    }
  }

  // Team operations
  Future<void> saveTeam(Team team) async {
    final db = await database;
    await db.insert(
      'teams',
      {
        'id': team.id,
        'name': team.name,
        'city': team.city,
        'captainId': team.captainId,
        'coachName': team.coachName,
        'logoUrl': team.logoUrl,
        'playerIds': team.playerIds.join(','),
        'stats': team.stats.toString(),
        'foundedDate': team.foundedDate.toIso8601String(),
        'venue': team.venue ?? '',
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> saveTeams(List<Team> teams) async {
    for (Team team in teams) {
      await saveTeam(team);
    }
  }

  Future<List<Team>> getTeams() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('teams');
    return List.generate(maps.length, (i) {
      return Team(
        id: maps[i]['id'],
        name: maps[i]['name'],
        city: maps[i]['city'],
        captainId: maps[i]['captainId'],
        coachName: maps[i]['coachName'],
        logoUrl: maps[i]['logoUrl'],
        playerIds: maps[i]['playerIds'].split(','),
        stats: _parseStats(maps[i]['stats']),
        foundedDate: DateTime.parse(maps[i]['foundedDate']),
        venue: maps[i]['venue'],
      );
    });
  }

  // Player operations
  Future<void> savePlayer(Player player) async {
    final db = await database;
    await db.insert(
      'players',
      {
        'id': player.id,
        'name': player.name,
        'teamId': player.teamId,
        'role': player.role,
        'battingStyle': player.battingStyle,
        'bowlingStyle': player.bowlingStyle,
        'imageUrl': player.imageUrl,
        'dateOfBirth': player.dateOfBirth.toIso8601String(),
        'city': player.city,
        'stats': player.stats.toString(),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> savePlayers(List<Player> players) async {
    for (Player player in players) {
      await savePlayer(player);
    }
  }

  Future<List<Player>> getPlayers() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('players');
    return List.generate(maps.length, (i) {
      return Player(
        id: maps[i]['id'],
        name: maps[i]['name'],
        teamId: maps[i]['teamId'],
        role: maps[i]['role'],
        battingStyle: maps[i]['battingStyle'],
        bowlingStyle: maps[i]['bowlingStyle'],
        imageUrl: maps[i]['imageUrl'],
        dateOfBirth: DateTime.parse(maps[i]['dateOfBirth']),
        city: maps[i]['city'],
        stats: _parseStats(maps[i]['stats']),
      );
    });
  }

  // Match operations
  Future<void> saveMatch(Match match) async {
    final db = await database;
    await db.insert(
      'matches',
      {
        'id': match.id,
        'team1Id': match.team1Id,
        'team2Id': match.team2Id,
        'venue': match.venue,
        'matchDate': match.matchDate.toIso8601String(),
        'matchType': match.matchType,
        'totalOvers': match.totalOvers,
        'tossWinner': match.tossWinner,
        'tossDecision': match.tossDecision,
        'currentInnings': match.currentInnings,
        'currentOver': match.currentOver,
        'currentBall': match.currentBall,
        'battingTeamId': match.battingTeamId,
        'bowlingTeamId': match.bowlingTeamId,
        'balls': match.balls.map((ball) => ball.toJson()).toList().toString(),
        'team1Score': match.team1Score.toString(),
        'team2Score': match.team2Score.toString(),
        'status': match.status,
        'result': match.result,
        'highlights': match.highlights.join(','),
        'createdAt': match.createdAt.toIso8601String(),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> updateMatch(Match match) async {
    final db = await database;
    await db.update(
      'matches',
      {
        'currentInnings': match.currentInnings,
        'currentOver': match.currentOver,
        'currentBall': match.currentBall,
        'battingTeamId': match.battingTeamId,
        'bowlingTeamId': match.bowlingTeamId,
        'balls': match.balls.map((ball) => ball.toJson()).toList().toString(),
        'team1Score': match.team1Score.toString(),
        'team2Score': match.team2Score.toString(),
        'status': match.status,
        'result': match.result,
        'highlights': match.highlights.join(','),
      },
      where: 'id = ?',
      whereArgs: [match.id],
    );
  }

  Future<List<Match>> getMatches() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('matches');
    return List.generate(maps.length, (i) {
      return Match(
        id: maps[i]['id'],
        team1Id: maps[i]['team1Id'],
        team2Id: maps[i]['team2Id'],
        venue: maps[i]['venue'],
        matchDate: DateTime.parse(maps[i]['matchDate']),
        matchType: maps[i]['matchType'],
        totalOvers: maps[i]['totalOvers'],
        tossWinner: maps[i]['tossWinner'],
        tossDecision: maps[i]['tossDecision'],
        currentInnings: maps[i]['currentInnings'],
        currentOver: maps[i]['currentOver'],
        currentBall: maps[i]['currentBall'],
        battingTeamId: maps[i]['battingTeamId'],
        bowlingTeamId: maps[i]['bowlingTeamId'],
        balls: _parseBalls(maps[i]['balls']),
        team1Score: _parseStats(maps[i]['team1Score']),
        team2Score: _parseStats(maps[i]['team2Score']),
        status: maps[i]['status'],
        result: maps[i]['result'],
        highlights: maps[i]['highlights'].split(','),
        createdAt: DateTime.parse(maps[i]['createdAt']),
      );
    });
  }

  // Tournament operations
  Future<void> saveTournament(Tournament tournament) async {
    final db = await database;
    await db.insert(
      'tournaments',
      {
        'id': tournament.id,
        'name': tournament.name,
        'description': tournament.description,
        'startDate': tournament.startDate.toIso8601String(),
        'endDate': tournament.endDate.toIso8601String(),
        'format': tournament.format,
        'teamIds': tournament.teamIds.join(','),
        'matchIds': tournament.matchIds.join(','),
        'status': tournament.status,
        'organizerId': tournament.organizerId,
        'venue': tournament.venue,
        'prizePool': tournament.prizePool,
        'rules': tournament.rules.toString(),
        'createdAt': tournament.createdAt.toIso8601String(),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> saveTournaments(List<Tournament> tournaments) async {
    for (Tournament tournament in tournaments) {
      await saveTournament(tournament);
    }
  }

  Future<List<Tournament>> getTournaments() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('tournaments');
    return List.generate(maps.length, (i) {
      return Tournament(
        id: maps[i]['id'],
        name: maps[i]['name'],
        description: maps[i]['description'],
        startDate: DateTime.parse(maps[i]['startDate']),
        endDate: DateTime.parse(maps[i]['endDate']),
        format: maps[i]['format'],
        teamIds: maps[i]['teamIds'].split(','),
        matchIds: maps[i]['matchIds'].split(','),
        status: maps[i]['status'],
        organizerId: maps[i]['organizerId'],
        venue: maps[i]['venue'],
        prizePool: maps[i]['prizePool'],
        rules: _parseStats(maps[i]['rules']),
        createdAt: DateTime.parse(maps[i]['createdAt']),
      );
    });
  }

  // Helper methods
  Map<String, dynamic> _parseStats(String statsString) {
    // Simple parsing for demo - in production use proper JSON parsing
    try {
      return {'parsed': statsString};
    } catch (e) {
      return {'error': 'Failed to parse stats'};
    }
  }

  List<Ball> _parseBalls(String ballsString) {
    // Simple parsing for demo - in production use proper JSON parsing
    try {
      return [];
    } catch (e) {
      return [];
    }
  }
} 