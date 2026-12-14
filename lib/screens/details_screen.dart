import 'package:flutter/material.dart';


class DetailsScreen extends StatelessWidget {
  final String jobTitle;
  final bool isRemote;
  final List<String> experiences;
  final int minSalary;
  final int maxSalary;

  const DetailsScreen({
    super.key,
    required this.jobTitle,
    required this.isRemote,
    required this.experiences,
    required this.minSalary,
    required this.maxSalary,
  });

  String _formatExperiences() {
    if (experiences.isEmpty) {
      return 'No coding experience';
    }
    if (experiences.length == 1) {
      return 'Experience in ${experiences[0]}';
    }
    if (experiences.length == 2) {
      return 'Experience in ${experiences[0]} and ${experiences[1]}';
    }
    return 'Experience in ${experiences[0]}, ${experiences[1]} and ${experiences[2]}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sharing opportunities'),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              jobTitle,
              style: const TextStyle(fontSize: 16),
            ),
            Text(
              isRemote ? '100% Remote' : 'On-site',
              style: const TextStyle(fontSize: 16),
            ),
            Text(
              _formatExperiences(),
              style: const TextStyle(fontSize: 16),
            ),
            Text(
              'Salary from ${minSalary}k to ${maxSalary}k',
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
