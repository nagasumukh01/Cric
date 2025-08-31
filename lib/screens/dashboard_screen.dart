import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reva_cricket/providers/cricket_provider.dart';
import 'package:reva_cricket/screens/create_match_screen.dart';
import 'package:reva_cricket/screens/create_team_screen.dart';
import 'package:reva_cricket/screens/create_tournament_screen.dart';
import 'package:reva_cricket/utils/app_theme.dart';
import 'package:reva_cricket/widgets/stat_card.dart';
import 'package:reva_cricket/widgets/quick_action_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        elevation: 0,
      ),
      body: Consumer<CricketProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome section
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppTheme.primaryGreen, AppTheme.secondaryGreen],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome to Reva Cricket!',
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Manage your cricket matches, teams, and tournaments with ease',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Stats section
                Text(
                  'Overview',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.5,
                  children: [
                    StatCard(
                      title: 'Teams',
                      value: provider.teams.length.toString(),
                      icon: Icons.group,
                      color: AppTheme.primaryGreen,
                    ),
                    StatCard(
                      title: 'Players',
                      value: provider.players.length.toString(),
                      icon: Icons.person,
                      color: AppTheme.secondaryGreen,
                    ),
                    StatCard(
                      title: 'Matches',
                      value: provider.matches.length.toString(),
                      icon: Icons.sports_cricket,
                      color: AppTheme.accentOrange,
                    ),
                    StatCard(
                      title: 'Tournaments',
                      value: provider.tournaments.length.toString(),
                      icon: Icons.emoji_events,
                      color: AppTheme.darkGreen,
                    ),
                  ],
                ),
                
                const SizedBox(height: 24),
                
                // Quick actions
                Text(
                  'Quick Actions',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.2,
                  children: [
                    QuickActionCard(
                      title: 'New Match',
                      subtitle: 'Start scoring',
                      icon: Icons.add_circle_outline,
                      color: AppTheme.primaryGreen,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CreateMatchScreen(),
                          ),
                        );
                      },
                    ),
                    QuickActionCard(
                      title: 'New Team',
                      subtitle: 'Create team',
                      icon: Icons.group_add,
                      color: AppTheme.secondaryGreen,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CreateTeamScreen(),
                          ),
                        );
                      },
                    ),
                    QuickActionCard(
                      title: 'New Tournament',
                      subtitle: 'Organize event',
                      icon: Icons.emoji_events,
                      color: AppTheme.accentOrange,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CreateTournamentScreen(),
                          ),
                        );
                      },
                    ),
                    QuickActionCard(
                      title: 'Live Matches',
                      subtitle: 'View ongoing',
                      icon: Icons.live_tv,
                      color: AppTheme.darkGreen,
                      onTap: () {
                        // Navigate to live matches
                      },
                    ),
                  ],
                ),
                
                const SizedBox(height: 24),
                
                // Recent activity
                if (provider.matches.isNotEmpty) ...[
                  Text(
                    'Recent Matches',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: provider.matches.take(3).length,
                    itemBuilder: (context, index) {
                      final match = provider.matches[index];
                      final team1 = provider.getTeamById(match.team1Id);
                      final team2 = provider.getTeamById(match.team2Id);
                      
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: AppTheme.primaryGreen,
                            child: Icon(
                              Icons.sports_cricket,
                              color: Colors.white,
                            ),
                          ),
                          title: Text(
                            '${team1?.name ?? 'Team 1'} vs ${team2?.name ?? 'Team 2'}',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          subtitle: Text(
                            '${match.venue} • ${match.status}',
                            style: TextStyle(color: AppTheme.grey),
                          ),
                          trailing: Chip(
                            label: Text(match.matchType),
                            backgroundColor: AppTheme.lightGreen,
                            labelStyle: TextStyle(color: AppTheme.darkGreen),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
} 