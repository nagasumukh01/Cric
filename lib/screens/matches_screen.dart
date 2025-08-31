import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reva_cricket/providers/cricket_provider.dart';
import 'package:reva_cricket/screens/create_match_screen.dart';
import 'package:reva_cricket/screens/live_scoring_screen.dart';
import 'package:reva_cricket/utils/app_theme.dart';

class MatchesScreen extends StatelessWidget {
  const MatchesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Matches'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CreateMatchScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Consumer<CricketProvider>(
        builder: (context, provider, child) {
          if (provider.matches.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.sports_cricket_outlined,
                    size: 80,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No matches yet',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Create your first match to start scoring',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Colors.grey[500],
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CreateMatchScreen(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Create Match'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryGreen,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: provider.matches.length,
            itemBuilder: (context, index) {
              final match = provider.matches[index];
              final team1 = provider.getTeamById(match.team1Id);
              final team2 = provider.getTeamById(match.team2Id);
              
              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: InkWell(
                  onTap: () {
                    if (match.status == 'Live') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => LiveScoringScreen(match: match),
                        ),
                      );
                    }
                  },
                  borderRadius: BorderRadius.circular(12),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Match header
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                '${team1?.name ?? 'Team 1'} vs ${team2?.name ?? 'Team 2'}',
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            _buildStatusChip(match.status),
                          ],
                        ),
                        
                        const SizedBox(height: 12),
                        
                        // Match details
                        Row(
                          children: [
                            Icon(Icons.place, size: 16, color: AppTheme.grey),
                            const SizedBox(width: 4),
                            Text(
                              match.venue,
                              style: TextStyle(color: AppTheme.grey),
                            ),
                            const SizedBox(width: 16),
                            Icon(Icons.schedule, size: 16, color: AppTheme.grey),
                            const SizedBox(width: 4),
                            Text(
                              '${match.matchDate.day}/${match.matchDate.month}/${match.matchDate.year}',
                              style: TextStyle(color: AppTheme.grey),
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: 16),
                        
                        // Score display
                        Row(
                          children: [
                            Expanded(
                              child: _buildTeamScore(
                                team1?.name ?? 'Team 1',
                                match.team1Score,
                                match.battingTeamId == match.team1Id,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: _buildTeamScore(
                                team2?.name ?? 'Team 2',
                                match.team2Score,
                                match.battingTeamId == match.team2Id,
                              ),
                            ),
                          ],
                        ),
                        
                        const SizedBox(height: 16),
                        
                        // Match info
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppTheme.lightGrey,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildMatchInfo('Type', match.matchType),
                              _buildMatchInfo('Overs', '${match.totalOvers}'),
                              _buildMatchInfo('Current', '${match.currentOver}.${match.currentBall}'),
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 16),
                        
                        // Action buttons
                        Row(
                          children: [
                            if (match.status == 'Live') ...[
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => LiveScoringScreen(match: match),
                                      ),
                                    );
                                  },
                                  icon: const Icon(Icons.live_tv),
                                  label: const Text('Continue Scoring'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppTheme.primaryGreen,
                                    foregroundColor: Colors.white,
                                  ),
                                ),
                              ),
                            ] else ...[
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: () {
                                    // View match details
                                  },
                                  icon: const Icon(Icons.visibility),
                                  label: const Text('View Details'),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: AppTheme.primaryGreen,
                                    side: BorderSide(color: AppTheme.primaryGreen),
                                  ),
                                ),
                              ),
                            ],
                            const SizedBox(width: 12),
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () {
                                  // Share match
                                },
                                icon: const Icon(Icons.share),
                                label: const Text('Share'),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: AppTheme.secondaryGreen,
                                  side: BorderSide(color: AppTheme.secondaryGreen),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildStatusChip(String status) {
    Color color;
    String label;
    
    switch (status) {
      case 'Live':
        color = Colors.green;
        label = 'LIVE';
        break;
      case 'Completed':
        color = Colors.blue;
        label = 'COMPLETED';
        break;
      case 'Upcoming':
        color = Colors.orange;
        label = 'UPCOMING';
        break;
      default:
        color = Colors.grey;
        label = status.toUpperCase();
    }
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildTeamScore(String teamName, Map<String, dynamic> score, bool isBatting) {
    final runs = score['runs'] ?? 0;
    final wickets = score['wickets'] ?? 0;
    final overs = score['overs'] ?? 0;
    
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isBatting ? AppTheme.lightGreen : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        border: isBatting ? Border.all(color: AppTheme.primaryGreen) : null,
      ),
      child: Column(
        children: [
          Text(
            teamName,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: isBatting ? AppTheme.darkGreen : Colors.black87,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),
          Text(
            '$runs/$wickets',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isBatting ? AppTheme.darkGreen : Colors.black87,
            ),
          ),
          Text(
            '${overs.toStringAsFixed(1)} overs',
            style: TextStyle(
              fontSize: 12,
              color: isBatting ? AppTheme.darkGreen : AppTheme.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMatchInfo(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: AppTheme.grey,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
} 