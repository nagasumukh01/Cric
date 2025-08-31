import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reva_cricket/providers/cricket_provider.dart';
import 'package:reva_cricket/screens/create_tournament_screen.dart';
import 'package:reva_cricket/utils/app_theme.dart';

class TournamentsScreen extends StatelessWidget {
  const TournamentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tournaments'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CreateTournamentScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Consumer<CricketProvider>(
        builder: (context, provider, child) {
          if (provider.tournaments.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.emoji_events_outlined,
                    size: 80,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No tournaments yet',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Create your first tournament to organize matches',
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
                          builder: (context) => const CreateTournamentScreen(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Create Tournament'),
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
            itemCount: provider.tournaments.length,
            itemBuilder: (context, index) {
              final tournament = provider.tournaments[index];
              final teams = tournament.teamIds.map((id) => provider.getTeamById(id)).where((team) => team != null).toList();
              
              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Tournament header
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  tournament.name,
                                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  tournament.description,
                                  style: TextStyle(
                                    color: AppTheme.grey,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          _buildStatusChip(tournament.status),
                        ],
                      ),
                      
                      const SizedBox(height: 16),
                      
                      // Tournament details
                      Row(
                        children: [
                          Icon(Icons.place, size: 16, color: AppTheme.grey),
                          const SizedBox(width: 4),
                          Text(
                            tournament.venue,
                            style: TextStyle(color: AppTheme.grey),
                          ),
                          const SizedBox(width: 16),
                          Icon(Icons.emoji_events, size: 16, color: AppTheme.grey),
                          const SizedBox(width: 4),
                          Text(
                            tournament.prizePool,
                            style: TextStyle(color: AppTheme.grey),
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: 16),
                      
                      // Date range
                      Row(
                        children: [
                          Icon(Icons.calendar_today, size: 16, color: AppTheme.grey),
                          const SizedBox(width: 4),
                          Text(
                            '${tournament.startDate.day}/${tournament.startDate.month} - ${tournament.endDate.day}/${tournament.endDate.month} ${tournament.endDate.year}',
                            style: TextStyle(color: AppTheme.grey),
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: 16),
                      
                      // Teams and format
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppTheme.lightGrey,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildTournamentInfo('Format', tournament.format),
                            _buildTournamentInfo('Teams', '${teams.length}'),
                            _buildTournamentInfo('Matches', '${tournament.matchIds.length}'),
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: 16),
                      
                      // Teams preview
                      if (teams.isNotEmpty) ...[
                        Text(
                          'Participating Teams',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: teams.take(4).map((team) {
                            return Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppTheme.primaryGreen.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: AppTheme.primaryGreen.withOpacity(0.3),
                                ),
                              ),
                              child: Text(
                                team!.name,
                                style: TextStyle(
                                  color: AppTheme.darkGreen,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        if (teams.length > 4) ...[
                          const SizedBox(height: 8),
                          Text(
                            '+${teams.length - 4} more teams',
                            style: TextStyle(
                              color: AppTheme.grey,
                              fontSize: 12,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                        const SizedBox(height: 16),
                      ],
                      
                      // Action buttons
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {
                                // View tournament details
                              },
                              icon: const Icon(Icons.visibility),
                              label: const Text('View Details'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppTheme.primaryGreen,
                                side: BorderSide(color: AppTheme.primaryGreen),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                // Manage tournament
                              },
                              icon: const Icon(Icons.settings),
                              label: const Text('Manage'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppTheme.secondaryGreen,
                                foregroundColor: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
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

  Widget _buildTournamentInfo(String label, String value) {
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