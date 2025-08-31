import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reva_cricket/models/match.dart';
import 'package:reva_cricket/providers/cricket_provider.dart';
import 'package:reva_cricket/utils/app_theme.dart';

class ScoreDisplay extends StatelessWidget {
  final Match match;

  const ScoreDisplay({
    super.key,
    required this.match,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<CricketProvider>(
      builder: (context, provider, child) {
        final team1 = provider.getTeamById(match.team1Id);
        final team2 = provider.getTeamById(match.team2Id);
        
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppTheme.primaryGreen, AppTheme.secondaryGreen],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            children: [
              // Teams
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: _buildTeamInfo(
                      team1?.name ?? 'Team 1',
                      match.team1Score,
                      match.battingTeamId == match.team1Id,
                    ),
                  ),
                  const Text(
                    'VS',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Expanded(
                    child: _buildTeamInfo(
                      team2?.name ?? 'Team 2',
                      match.team2Score,
                      match.battingTeamId == match.team2Id,
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 20),
              
              // Current status
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.live_tv,
                      color: Colors.white,
                      size: 16,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${match.currentInnings} Innings • ${match.currentOver}.${match.currentBall} overs',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Match info
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildInfoItem('Venue', match.venue),
                  _buildInfoItem('Type', match.matchType),
                  _buildInfoItem('Total Overs', '${match.totalOvers}'),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTeamInfo(String teamName, Map<String, dynamic> score, bool isBatting) {
    final runs = score['runs'] ?? 0;
    final wickets = score['wickets'] ?? 0;
    final overs = score['overs'] ?? 0;
    
    return Column(
      children: [
        Text(
          teamName,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isBatting ? Colors.white.withOpacity(0.2) : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            border: isBatting ? Border.all(color: Colors.white, width: 2) : null,
          ),
          child: Column(
            children: [
              Text(
                '$runs/$wickets',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '${overs.toStringAsFixed(1)} overs',
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
        if (isBatting) ...[
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              'BATTING',
              style: TextStyle(
                color: AppTheme.primaryGreen,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildInfoItem(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
} 