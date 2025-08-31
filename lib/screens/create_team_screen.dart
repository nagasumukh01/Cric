import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reva_cricket/models/team.dart';
import 'package:reva_cricket/providers/cricket_provider.dart';
import 'package:reva_cricket/utils/app_theme.dart';

class CreateTeamScreen extends StatefulWidget {
  const CreateTeamScreen({super.key});

  @override
  State<CreateTeamScreen> createState() => _CreateTeamScreenState();
}

class _CreateTeamScreenState extends State<CreateTeamScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _cityController = TextEditingController();
  final _coachController = TextEditingController();
  final _venueController = TextEditingController();
  DateTime _foundedDate = DateTime.now();

  @override
  void dispose() {
    _nameController.dispose();
    _cityController.dispose();
    _coachController.dispose();
    _venueController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create New Team'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Team Information',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),
                      
                      TextFormField(
                        controller: _nameController,
                        decoration: const InputDecoration(
                          labelText: 'Team Name',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.sports_cricket),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter team name';
                          }
                          return null;
                        },
                      ),
                      
                      const SizedBox(height: 16),
                      
                      TextFormField(
                        controller: _cityController,
                        decoration: const InputDecoration(
                          labelText: 'City',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.location_city),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter city';
                          }
                          return null;
                        },
                      ),
                      
                      const SizedBox(height: 16),
                      
                      TextFormField(
                        controller: _coachController,
                        decoration: const InputDecoration(
                          labelText: 'Coach Name',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.person),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter coach name';
                          }
                          return null;
                        },
                      ),
                      
                      const SizedBox(height: 16),
                      
                      TextFormField(
                        controller: _venueController,
                        decoration: const InputDecoration(
                          labelText: 'Home Venue (Optional)',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.place),
                        ),
                      ),
                      
                      const SizedBox(height: 16),
                      
                      // Founded date
                      Text(
                        'Founded Date',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      InkWell(
                        onTap: () async {
                          final date = await showDatePicker(
                            context: context,
                            initialDate: _foundedDate,
                            firstDate: DateTime(1900),
                            lastDate: DateTime.now(),
                          );
                          if (date != null) {
                            setState(() {
                              _foundedDate = date;
                            });
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.calendar_today, color: AppTheme.grey),
                              const SizedBox(width: 12),
                              Text(
                                '${_foundedDate.day}/${_foundedDate.month}/${_foundedDate.year}',
                                style: const TextStyle(fontSize: 16),
                              ),
                              const Spacer(),
                              Icon(Icons.arrow_drop_down, color: AppTheme.grey),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 30),
              
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _createTeam,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryGreen,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    'Create Team',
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
      ),
    );
  }

  void _createTeam() {
    if (_formKey.currentState!.validate()) {
      final provider = context.read<CricketProvider>();
      
      final team = Team(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: _nameController.text,
        city: _cityController.text,
        captainId: '', // Will be assigned later
        coachName: _coachController.text,
        logoUrl: 'https://example.com/default_logo.png',
        playerIds: [],
        stats: {'matches': 0, 'wins': 0, 'losses': 0},
        foundedDate: _foundedDate,
      );

      provider.createTeam(team);
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Team ${team.name} created successfully!'),
          backgroundColor: AppTheme.primaryGreen,
        ),
      );
      
      Navigator.pop(context);
    }
  }
} 