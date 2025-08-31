import 'package:flutter/foundation.dart';
import 'package:reva_cricket/models/player.dart';
import 'package:reva_cricket/models/team.dart';
import 'package:reva_cricket/models/match.dart';
import 'package:reva_cricket/models/tournament.dart';
import 'package:reva_cricket/models/ball.dart';
import 'package:reva_cricket/services/database_service.dart';
import 'package:flutter/foundation.dart';

class CricketProvider extends ChangeNotifier {
  final DatabaseService _databaseService = DatabaseService();
  
  List<Player> _players = [];
  List<Team> _teams = [];
  List<Match> _matches = [];
  List<Tournament> _tournaments = [];
  Match? _currentMatch;
  bool _isLoading = false;

  // Getters
  List<Player> get players => _players;
  List<Team> get teams => _teams;
  List<Match> get matches => _matches;
  List<Tournament> get tournaments => _tournaments;
  Match? get currentMatch => _currentMatch;
  bool get isLoading => _isLoading;

  // Initialize with sample data
  Future<void> initializeApp() async {
    _setLoading(true);
    try {
      if (!kIsWeb) {
        await _databaseService.initializeDatabase();
        await _loadDataFromDatabase();
      }
      await _loadSampleData();
    } catch (e) {
      debugPrint('Error initializing app: $e');
    }
    _setLoading(false);
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  Future<void> _loadSampleData() async {
    // Create sample teams
    final team1 = Team(
      id: 'team1',
      name: 'Mumbai Indians',
      city: 'Mumbai',
      captainId: 'player1',
      coachName: 'Mahela Jayawardene',
      logoUrl: 'https://example.com/mi_logo.png',
      playerIds: ['player1', 'player2', 'player3', 'player4', 'player5'],
      stats: {'matches': 0, 'wins': 0, 'losses': 0},
      foundedDate: DateTime(2008),
      venue: 'Wankhede Stadium',
    );

    final team2 = Team(
      id: 'team2',
      name: 'Chennai Super Kings',
      city: 'Chennai',
      captainId: 'player6',
      coachName: 'Stephen Fleming',
      logoUrl: 'https://example.com/csk_logo.png',
      playerIds: ['player6', 'player7', 'player8', 'player9', 'player10'],
      stats: {'matches': 0, 'wins': 0, 'losses': 0},
      foundedDate: DateTime(2008),
      venue: 'M. A. Chidambaram Stadium',
    );

    _teams = [team1, team2];

    // Create sample players
    _players = [
      Player(
        id: 'player1',
        name: 'Rohit Sharma',
        teamId: 'team1',
        role: 'Batsman',
        battingStyle: 'Right-handed',
        bowlingStyle: 'Off-spin',
        imageUrl: 'https://example.com/rohit.png',
        dateOfBirth: DateTime(1987, 4, 30),
        city: 'Mumbai',
        stats: {'matches': 0, 'runs': 0, 'wickets': 0},
      ),
      Player(
        id: 'player2',
        name: 'Jasprit Bumrah',
        teamId: 'team1',
        role: 'Bowler',
        battingStyle: 'Right-handed',
        bowlingStyle: 'Fast',
        imageUrl: 'https://example.com/bumrah.png',
        dateOfBirth: DateTime(1993, 12, 6),
        city: 'Ahmedabad',
        stats: {'matches': 0, 'runs': 0, 'wickets': 0},
      ),
      Player(
        id: 'player6',
        name: 'MS Dhoni',
        teamId: 'team2',
        role: 'Wicket-keeper',
        battingStyle: 'Right-handed',
        bowlingStyle: 'Medium',
        imageUrl: 'https://example.com/dhoni.png',
        dateOfBirth: DateTime(1981, 7, 7),
        city: 'Ranchi',
        stats: {'matches': 0, 'runs': 0, 'wickets': 0},
      ),
      Player(
        id: 'player7',
        name: 'Ravindra Jadeja',
        teamId: 'team2',
        role: 'All-rounder',
        battingStyle: 'Left-handed',
        bowlingStyle: 'Spin',
        imageUrl: 'https://example.com/jadeja.png',
        dateOfBirth: DateTime(1988, 12, 6),
        city: 'Jamnagar',
        stats: {'matches': 0, 'runs': 0, 'wickets': 0},
      ),
    ];

    // Create sample tournament
    final tournament = Tournament(
      id: 'tournament1',
      name: 'Reva Premier League 2024',
      description: 'Annual cricket tournament for Reva University',
      startDate: DateTime(2024, 3, 1),
      endDate: DateTime(2024, 4, 30),
      format: 'League',
      teamIds: ['team1', 'team2'],
      matchIds: [],
      status: 'Upcoming',
      organizerId: 'org1',
      venue: 'Reva University Ground',
      prizePool: '₹50,000',
      rules: {'overs': 20, 'players': 11},
      createdAt: DateTime.now(),
    );

    _tournaments = [tournament];

    // Save to database (only for mobile)
    if (!kIsWeb) {
      await _databaseService.saveTeams(_teams);
      await _databaseService.savePlayers(_players);
      await _databaseService.saveTournaments(_tournaments);
    }
  }

  Future<void> _loadDataFromDatabase() async {
    try {
      if (!kIsWeb) {
        _teams = await _databaseService.getTeams();
        _players = await _databaseService.getPlayers();
        _matches = await _databaseService.getMatches();
        _tournaments = await _databaseService.getTournaments();
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error loading data from database: $e');
    }
  }

  // Match operations
  Future<void> createMatch(Match match) async {
    try {
      if (!kIsWeb) {
        await _databaseService.saveMatch(match);
      }
      _matches.add(match);
      notifyListeners();
    } catch (e) {
      debugPrint('Error creating match: $e');
    }
  }

  Future<void> updateMatch(Match match) async {
    try {
      if (!kIsWeb) {
        await _databaseService.updateMatch(match);
      }
      final index = _matches.indexWhere((m) => m.id == match.id);
      if (index != -1) {
        _matches[index] = match;
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error updating match: $e');
    }
  }

  void setCurrentMatch(Match match) {
    _currentMatch = match;
    notifyListeners();
  }

  // Ball operations
  Future<void> addBall(Ball ball) async {
    if (_currentMatch != null) {
      final updatedMatch = _currentMatch!.copyWith(
        balls: [..._currentMatch!.balls, ball],
        currentOver: ball.overNumber,
        currentBall: ball.ballNumber,
      );
      
      await updateMatch(updatedMatch);
      setCurrentMatch(updatedMatch);
    }
  }

  // Team operations
  Future<void> createTeam(Team team) async {
    try {
      if (!kIsWeb) {
        await _databaseService.saveTeam(team);
      }
      _teams.add(team);
      notifyListeners();
    } catch (e) {
      debugPrint('Error creating team: $e');
    }
  }

  // Player operations
  Future<void> createPlayer(Player player) async {
    try {
      if (!kIsWeb) {
        await _databaseService.savePlayer(player);
      }
      _players.add(player);
      notifyListeners();
    } catch (e) {
      debugPrint('Error creating player: $e');
    }
  }

  // Tournament operations
  Future<void> createTournament(Tournament tournament) async {
    try {
      if (!kIsWeb) {
        await _databaseService.saveTournament(tournament);
      }
      _tournaments.add(tournament);
      notifyListeners();
    } catch (e) {
      debugPrint('Error creating tournament: $e');
    }
  }

  // Get team by ID
  Team? getTeamById(String teamId) {
    try {
      return _teams.firstWhere((team) => team.id == teamId);
    } catch (e) {
      return null;
    }
  }

  // Get player by ID
  Player? getPlayerById(String playerId) {
    try {
      return _players.firstWhere((player) => player.id == playerId);
    } catch (e) {
      return null;
    }
  }

  // Get matches by team
  List<Match> getMatchesByTeam(String teamId) {
    return _matches.where((match) => 
      match.team1Id == teamId || match.team2Id == teamId
    ).toList();
  }

  // Get players by team
  List<Player> getPlayersByTeam(String teamId) {
    return _players.where((player) => player.teamId == teamId).toList();
  }
} 