import 'package:flutter/material.dart';
import 'package:reva_cricket/utils/app_theme.dart';

class ScoringButtons extends StatefulWidget {
  final Function(Map<String, dynamic>) onBallScored;
  final int currentOver;
  final int currentBall;

  const ScoringButtons({
    super.key,
    required this.onBallScored,
    required this.currentOver,
    required this.currentBall,
  });

  @override
  State<ScoringButtons> createState() => _ScoringButtonsState();
}

class _ScoringButtonsState extends State<ScoringButtons> {
  String? _selectedWicketType;
  String? _selectedExtraType;
  int _extraRuns = 0;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Runs section
          _buildSectionTitle('Runs'),
          const SizedBox(height: 12),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 4,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.2,
            children: [
              for (int runs = 0; runs <= 6; runs++)
                _buildScoringButton(
                  runs == 0 ? '0' : runs.toString(),
                  runs == 0 ? AppTheme.grey : AppTheme.primaryGreen,
                  () => _scoreRuns(runs),
                ),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Extras section
          _buildSectionTitle('Extras'),
          const SizedBox(height: 12),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 3,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.5,
            children: [
              _buildScoringButton('Wide', AppTheme.accentOrange, _showWideDialog),
              _buildScoringButton('No Ball', AppTheme.accentOrange, _showNoBallDialog),
              _buildScoringButton('Bye', AppTheme.accentOrange, _showByeDialog),
              _buildScoringButton('Leg Bye', AppTheme.accentOrange, _showLegByeDialog),
              _buildScoringButton('Dead Ball', AppTheme.accentOrange, _showDeadBallDialog),
              _buildScoringButton('Penalty', AppTheme.accentOrange, _showPenaltyDialog),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Wickets section
          _buildSectionTitle('Wickets'),
          const SizedBox(height: 12),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 3,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.5,
            children: [
              _buildScoringButton('Bowled', Colors.red, () => _showWicketDialog('Bowled')),
              _buildScoringButton('Caught', Colors.red, () => _showWicketDialog('Caught')),
              _buildScoringButton('LBW', Colors.red, () => _showWicketDialog('LBW')),
              _buildScoringButton('Run Out', Colors.red, () => _showWicketDialog('Run Out')),
              _buildScoringButton('Stumped', Colors.red, () => _showWicketDialog('Stumped')),
              _buildScoringButton('Hit Wicket', Colors.red, () => _showWicketDialog('Hit Wicket')),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Over completion
          _buildSectionTitle('Over Management'),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _completeOver,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Complete Over'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.darkGreen,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _changeInnings,
                  icon: const Icon(Icons.swap_horiz),
                  label: const Text('Change Innings'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.secondaryGreen,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.bold,
        color: AppTheme.darkGreen,
      ),
    );
  }

  Widget _buildScoringButton(String label, Color color, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.all(12),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 14,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  void _scoreRuns(int runs) {
    widget.onBallScored({
      'runs': runs,
      'ballType': 'Normal',
      'commentary': runs == 0 ? 'Dot ball' : '$runs runs scored',
    });
  }

  void _showWideDialog() {
    _showExtraDialog('Wide', 'How many extra runs?');
  }

  void _showNoBallDialog() {
    _showExtraDialog('No Ball', 'How many extra runs?');
  }

  void _showByeDialog() {
    _showExtraDialog('Bye', 'How many extra runs?');
  }

  void _showLegByeDialog() {
    _showExtraDialog('Leg Bye', 'How many extra runs?');
  }

  void _showDeadBallDialog() {
    _showExtraDialog('Dead Ball', 'How many extra runs?');
  }

  void _showPenaltyDialog() {
    _showExtraDialog('Penalty', 'How many penalty runs?');
  }

  void _showExtraDialog(String extraType, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(extraType),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                for (int runs = 0; runs <= 5; runs++)
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      widget.onBallScored({
                        'runs': runs,
                        'ballType': extraType,
                        'isExtra': true,
                        'extraRuns': runs,
                        'extraType': extraType,
                        'commentary': '$extraType - $runs extra runs',
                      });
                    },
                    child: Text('$runs'),
                  ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  void _showWicketDialog(String wicketType) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('$wicketType - Wicket!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('How many runs scored on this ball?'),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                for (int runs = 0; runs <= 6; runs++)
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      widget.onBallScored({
                        'runs': runs,
                        'ballType': 'Normal',
                        'wicketType': wicketType,
                        'commentary': '$wicketType! Wicket falls for $runs runs',
                      });
                    },
                    child: Text('$runs'),
                  ),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  void _completeOver() {
    // Logic to complete over
    widget.onBallScored({
      'runs': 0,
      'ballType': 'Over Complete',
      'commentary': 'Over completed',
    });
  }

  void _changeInnings() {
    // Logic to change innings
    widget.onBallScored({
      'runs': 0,
      'ballType': 'Innings Change',
      'commentary': 'Innings changed',
    });
  }
} 