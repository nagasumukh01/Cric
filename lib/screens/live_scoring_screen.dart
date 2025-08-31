import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reva_cricket/models/match.dart';
import 'package:reva_cricket/models/ball.dart';
import 'package:reva_cricket/models/player.dart';
import 'package:reva_cricket/providers/cricket_provider.dart';
import 'package:reva_cricket/utils/app_theme.dart';
import 'package:reva_cricket/widgets/score_display.dart';
import 'package:reva_cricket/widgets/scoring_buttons.dart';
import 'package:reva_cricket/widgets/ball_by_ball.dart';

class LiveScoringScreen extends StatefulWidget {
  final Match match;

  const LiveScoringScreen({
    super.key,
    required this.match,
  });

  @override
  State<LiveScoringScreen> createState() => _LiveScoringScreenState();
}

class _LiveScoringScreenState extends State<LiveScoringScreen> {
  String? _selectedBatsmanId;
  String? _selectedBowlerId;
  String? _selectedNonStrikerId;
  String? _selectedFielderId;

  @override
  void initState() {
    super.initState();
    _initializePlayers();
  }

  void _initializePlayers() {
    final provider = context.read<CricketProvider>();
    final battingTeam = provider.getTeamById(widget.match.battingTeamId);
    final bowlingTeam = provider.getTeamById(widget.match.bowlingTeamId);
    
    if (battingTeam != null && battingTeam.playerIds.isNotEmpty) {
      _selectedBatsmanId = battingTeam.playerIds.first;
      if (battingTeam.playerIds.length > 1) {
        _selectedNonStrikerId = battingTeam.playerIds[1];
      }
    }
    
    if (bowlingTeam != null && bowlingTeam.playerIds.isNotEmpty) {
      _selectedBowlerId = bowlingTeam.playerIds.first;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Live Scoring - ${widget.match.matchType}'),
        backgroundColor: AppTheme.primaryGreen,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.scoreboard),
            onPressed: () {
              // Navigate to scorecard
            },
          ),
        ],
      ),
      body: Consumer<CricketProvider>(
        builder: (context, provider, child) {
          final currentMatch = provider.currentMatch ?? widget.match;
          
          return Column(
            children: [
              // Score display
              ScoreDisplay(match: currentMatch),
              
              // Player selection
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppTheme.lightGrey,
                  border: Border(
                    bottom: BorderSide(color: Colors.grey.shade300),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _buildPlayerDropdown(
                            'Batsman',
                            _selectedBatsmanId,
                            currentMatch.battingTeamId,
                            (value) => setState(() => _selectedBatsmanId = value),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildPlayerDropdown(
                            'Bowler',
                            _selectedBowlerId,
                            currentMatch.bowlingTeamId,
                            (value) => setState(() => _selectedBowlerId = value),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _buildPlayerDropdown(
                            'Non-Striker',
                            _selectedNonStrikerId,
                            currentMatch.battingTeamId,
                            (value) => setState(() => _selectedNonStrikerId = value),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildPlayerDropdown(
                            'Fielder',
                            _selectedFielderId,
                            currentMatch.bowlingTeamId,
                            (value) => setState(() => _selectedFielderId = value),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              
              // Scoring buttons
              Expanded(
                child: ScoringButtons(
                  onBallScored: (ballData) => _addBall(ballData),
                  currentOver: currentMatch.currentOver,
                  currentBall: currentMatch.currentBall,
                ),
              ),
              
              // Ball by ball commentary
              Container(
                height: 200,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  border: Border(
                    top: BorderSide(color: Colors.grey.shade300),
                  ),
                ),
                child: BallByBall(balls: currentMatch.balls),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildPlayerDropdown(
    String label,
    String? selectedValue,
    String teamId,
    Function(String?) onChanged,
  ) {
    final provider = context.read<CricketProvider>();
    final team = provider.getTeamById(teamId);
    final players = team != null ? provider.getPlayersByTeam(teamId) : <Player>[];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 4),
        DropdownButtonFormField<String>(
          value: selectedValue,
          decoration: const InputDecoration(
            isDense: true,
            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            border: OutlineInputBorder(),
          ),
          items: players.map((player) {
            return DropdownMenuItem<String>(
              value: player.id,
              child: Text(
                player.name,
                style: const TextStyle(fontSize: 14),
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }

  void _addBall(Map<String, dynamic> ballData) {
    if (_selectedBatsmanId == null || _selectedBowlerId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select batsman and bowler'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final provider = context.read<CricketProvider>();
    final currentMatch = provider.currentMatch ?? widget.match;
    
    final ball = Ball(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      overNumber: currentMatch.currentOver,
      ballNumber: currentMatch.currentBall + 1,
      batsmanId: _selectedBatsmanId!,
      bowlerId: _selectedBowlerId!,
      nonStrikerId: _selectedNonStrikerId ?? _selectedBatsmanId!,
      runs: ballData['runs'] ?? 0,
      ballType: ballData['ballType'] ?? 'Normal',
      wicketType: ballData['wicketType'] ?? '',
      wicketPlayerId: ballData['wicketPlayerId'] ?? '',
      fielderId: ballData['fielderId'] ?? '',
      commentary: ballData['commentary'] ?? '',
      isExtra: ballData['isExtra'] ?? false,
      extraRuns: ballData['extraRuns'] ?? 0,
      extraType: ballData['extraType'] ?? '',
      timestamp: DateTime.now(),
    );

    provider.addBall(ball);
  }
} 