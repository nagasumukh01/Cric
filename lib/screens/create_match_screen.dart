import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reva_cricket/models/match.dart';
import 'package:reva_cricket/providers/cricket_provider.dart';
import 'package:reva_cricket/screens/live_scoring_screen.dart';
import 'package:reva_cricket/utils/app_theme.dart';

class CreateMatchScreen extends StatefulWidget {
  const CreateMatchScreen({super.key});

  @override
  State<CreateMatchScreen> createState() => _CreateMatchScreenState();
}

class _CreateMatchScreenState extends State<CreateMatchScreen> {
  final _formKey = GlobalKey<FormState>();
  final _venueController = TextEditingController();
  String? _selectedTeam1Id;
  String? _selectedTeam2Id;
  String _matchType = 'T20';
  int _totalOvers = 20;
  String _tossWinner = '';
  String _tossDecision = '';

  @override
  void dispose() {
    _venueController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create New Match'),
        elevation: 0,
      ),
      body: Consumer<CricketProvider>(
        builder: (context, provider, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Match setup card
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Match Setup',
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 20),
                          
                          // Team 1 selection
                          Text(
                            'Team 1',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          DropdownButtonFormField<String>(
                            value: _selectedTeam1Id,
                            decoration: const InputDecoration(
                              labelText: 'Select Team 1',
                              border: OutlineInputBorder(),
                            ),
                            items: provider.teams.map((team) {
                              return DropdownMenuItem(
                                value: team.id,
                                child: Text(team.name),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                _selectedTeam1Id = value;
                              });
                            },
                            validator: (value) {
                              if (value == null) {
                                return 'Please select Team 1';
                              }
                              return null;
                            },
                          ),
                          
                          const SizedBox(height: 16),
                          
                          // Team 2 selection
                          Text(
                            'Team 2',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          DropdownButtonFormField<String>(
                            value: _selectedTeam2Id,
                            decoration: const InputDecoration(
                              labelText: 'Select Team 2',
                              border: OutlineInputBorder(),
                            ),
                            items: provider.teams.map((team) {
                              return DropdownMenuItem(
                                value: team.id,
                                child: Text(team.name),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                _selectedTeam2Id = value;
                              });
                            },
                            validator: (value) {
                              if (value == null) {
                                return 'Please select Team 2';
                              }
                              if (value == _selectedTeam1Id) {
                                return 'Team 2 must be different from Team 1';
                              }
                              return null;
                            },
                          ),
                          
                          const SizedBox(height: 16),
                          
                          // Venue
                          TextFormField(
                            controller: _venueController,
                            decoration: const InputDecoration(
                              labelText: 'Venue',
                              border: OutlineInputBorder(),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter venue';
                              }
                              return null;
                            },
                          ),
                          
                          const SizedBox(height: 16),
                          
                          // Match type
                          Text(
                            'Match Type',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          DropdownButtonFormField<String>(
                            value: _matchType,
                            decoration: const InputDecoration(
                              labelText: 'Select Match Type',
                              border: OutlineInputBorder(),
                            ),
                            items: const [
                              DropdownMenuItem(value: 'T20', child: Text('T20')),
                              DropdownMenuItem(value: 'ODI', child: Text('ODI')),
                              DropdownMenuItem(value: 'Test', child: Text('Test')),
                              DropdownMenuItem(value: 'Local', child: Text('Local')),
                            ],
                            onChanged: (value) {
                              setState(() {
                                _matchType = value!;
                                _totalOvers = value == 'T20' ? 20 : value == 'ODI' ? 50 : 90;
                              });
                            },
                          ),
                          
                          const SizedBox(height: 16),
                          
                          // Total overs
                          Text(
                            'Total Overs',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          DropdownButtonFormField<int>(
                            value: _totalOvers,
                            decoration: const InputDecoration(
                              labelText: 'Select Total Overs',
                              border: OutlineInputBorder(),
                            ),
                            items: [10, 15, 20, 25, 30, 35, 40, 45, 50].map((overs) {
                              return DropdownMenuItem(
                                value: overs,
                                child: Text('$overs overs'),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                _totalOvers = value!;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Toss card
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Toss Details',
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 20),
                          
                          // Toss winner
                          Text(
                            'Toss Winner',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          DropdownButtonFormField<String>(
                            value: _tossWinner.isEmpty ? null : _tossWinner,
                            decoration: const InputDecoration(
                              labelText: 'Select Toss Winner',
                              border: OutlineInputBorder(),
                            ),
                            items: [
                              if (_selectedTeam1Id != null)
                                DropdownMenuItem(
                                  value: _selectedTeam1Id,
                                  child: Text(provider.getTeamById(_selectedTeam1Id!)?.name ?? ''),
                                ),
                              if (_selectedTeam2Id != null)
                                DropdownMenuItem(
                                  value: _selectedTeam2Id,
                                  child: Text(provider.getTeamById(_selectedTeam2Id!)?.name ?? ''),
                                ),
                            ],
                            onChanged: (value) {
                              setState(() {
                                _tossWinner = value ?? '';
                              });
                            },
                          ),
                          
                          const SizedBox(height: 16),
                          
                          // Toss decision
                          if (_tossWinner.isNotEmpty) ...[
                            Text(
                              'Toss Decision',
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 8),
                            DropdownButtonFormField<String>(
                              value: _tossDecision.isEmpty ? null : _tossDecision,
                              decoration: const InputDecoration(
                                labelText: 'Select Toss Decision',
                                border: OutlineInputBorder(),
                              ),
                              items: const [
                                DropdownMenuItem(value: 'Bat', child: Text('Bat')),
                                DropdownMenuItem(value: 'Bowl', child: Text('Bowl')),
                              ],
                              onChanged: (value) {
                                setState(() {
                                  _tossDecision = value ?? '';
                                });
                              },
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 30),
                  
                  // Create match button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _canCreateMatch() ? _createMatch : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryGreen,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        'Create Match & Start Scoring',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  bool _canCreateMatch() {
    return _selectedTeam1Id != null &&
           _selectedTeam2Id != null &&
           _venueController.text.isNotEmpty &&
           _tossWinner.isNotEmpty &&
           _tossDecision.isNotEmpty;
  }

  void _createMatch() {
    if (_formKey.currentState!.validate()) {
      final provider = context.read<CricketProvider>();
      
      final match = Match(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        team1Id: _selectedTeam1Id!,
        team2Id: _selectedTeam2Id!,
        venue: _venueController.text,
        matchDate: DateTime.now(),
        matchType: _matchType,
        totalOvers: _totalOvers,
        tossWinner: _tossWinner,
        tossDecision: _tossDecision,
        currentInnings: '1st',
        currentOver: 0,
        currentBall: 0,
        battingTeamId: _tossDecision == 'Bat' ? _tossWinner : (_tossWinner == _selectedTeam1Id ? _selectedTeam2Id! : _selectedTeam1Id!),
        bowlingTeamId: _tossDecision == 'Bat' ? (_tossWinner == _selectedTeam1Id ? _selectedTeam2Id! : _selectedTeam1Id!) : _tossWinner,
        balls: [],
        team1Score: {'runs': 0, 'wickets': 0, 'overs': 0},
        team2Score: {'runs': 0, 'wickets': 0, 'overs': 0},
        status: 'Live',
        result: '',
        highlights: [],
        createdAt: DateTime.now(),
      );

      provider.createMatch(match);
      provider.setCurrentMatch(match);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => LiveScoringScreen(match: match),
        ),
      );
    }
  }
} 