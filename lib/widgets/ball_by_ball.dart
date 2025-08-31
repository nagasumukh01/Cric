import 'package:flutter/material.dart';
import 'package:reva_cricket/models/ball.dart';
import 'package:reva_cricket/utils/app_theme.dart';

class BallByBall extends StatelessWidget {
  final List<Ball> balls;

  const BallByBall({
    super.key,
    required this.balls,
  });

  @override
  Widget build(BuildContext context) {
    if (balls.isEmpty) {
      return const Center(
        child: Text(
          'No balls bowled yet',
          style: TextStyle(
            color: Colors.grey,
            fontSize: 16,
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Ball by Ball Commentary',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '${balls.length} balls',
              style: TextStyle(
                color: AppTheme.grey,
                fontSize: 12,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Expanded(
          child: ListView.builder(
            reverse: true,
            itemCount: balls.length,
            itemBuilder: (context, index) {
              final ball = balls[balls.length - 1 - index];
              return _buildBallItem(ball, context);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildBallItem(Ball ball, BuildContext context) {
    final isWicket = ball.wicketType.isNotEmpty;
    final isExtra = ball.isExtra;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isWicket 
              ? Colors.red.withOpacity(0.3)
              : isExtra 
                  ? AppTheme.accentOrange.withOpacity(0.3)
                  : Colors.grey.withOpacity(0.2),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Ball number
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isWicket 
                  ? Colors.red.withOpacity(0.1)
                  : isExtra 
                      ? AppTheme.accentOrange.withOpacity(0.1)
                      : AppTheme.primaryGreen.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isWicket 
                    ? Colors.red
                    : isExtra 
                        ? AppTheme.accentOrange
                        : AppTheme.primaryGreen,
                width: 2,
              ),
            ),
            child: Center(
              child: Text(
                '${ball.overNumber}.${ball.ballNumber}',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: isWicket 
                      ? Colors.red
                      : isExtra 
                          ? AppTheme.accentOrange
                          : AppTheme.primaryGreen,
                ),
              ),
            ),
          ),
          
          const SizedBox(width: 12),
          
          // Ball details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    // Runs
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: ball.runs > 0 
                            ? AppTheme.primaryGreen.withOpacity(0.1)
                            : Colors.grey.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${ball.runs} run${ball.runs == 1 ? '' : 's'}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: ball.runs > 0 ? AppTheme.primaryGreen : Colors.grey,
                        ),
                      ),
                    ),
                    
                    if (isExtra) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppTheme.accentOrange.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          ball.extraType,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.accentOrange,
                          ),
                        ),
                      ),
                    ],
                    
                    if (isWicket) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.red.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          'W',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.red,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                
                const SizedBox(height: 4),
                
                // Commentary
                Text(
                  ball.commentary,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                  ),
                ),
                
                const SizedBox(height: 4),
                
                // Ball type
                Text(
                  ball.ballType,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppTheme.grey,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),
          
          // Time
          Text(
            _formatTime(ball.timestamp),
            style: TextStyle(
              fontSize: 10,
              color: AppTheme.grey,
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);
    
    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inDays}d ago';
    }
  }
} 