import 'package:flutter/material.dart';
import 'details_screen.dart';

class OpportunityFormScreen extends StatefulWidget {
  const OpportunityFormScreen({super.key});

  @override
  State<OpportunityFormScreen> createState() => _OpportunityFormScreenState();
}

class _OpportunityFormScreenState extends State<OpportunityFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _jobTitleController = TextEditingController();

  bool _isRemote = false;
  bool _flutter = false;
  bool _android = false;
  bool _ios = false;
  bool _showExperienceError = false;
  RangeValues _salaryRange = const RangeValues(20, 40);

  @override
  void dispose() {
    _jobTitleController.dispose();
    super.dispose();
  }

  void _verDetalles() {
    final isFormValid = _formKey.currentState!.validate();
    final hasExperience = _flutter || _android || _ios;

    setState(() {
      _showExperienceError = !hasExperience;
    });

    if (isFormValid && hasExperience) {
      final List<String> experiences = [];
      if (_flutter) experiences.add('Flutter');
      if (_android) experiences.add('Android');
      if (_ios) experiences.add('iOS');

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => DetailsScreen(
            jobTitle: _jobTitleController.text.trim(),
            isRemote: _isRemote,
            experiences: experiences,
            minSalary: _salaryRange.start.round(),
            maxSalary: _salaryRange.end.round(),
          ),
        ),
      );
    }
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
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: TextFormField(
                  controller: _jobTitleController,
                  decoration: const InputDecoration(
                    labelText: 'Job Title',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter a job title';
                    }
                    return null;
                  },
                ),
              ),
              SwitchListTile(
                title: const Text('Remote'),
                value: _isRemote,
                onChanged: (value) {
                  setState(() {
                    _isRemote = value;
                  });
                },
              ),
              const Divider(),
              const SizedBox(height: 8),
              const Text('Coding experience in'),
              CheckboxListTile(
                title: const Text('Flutter'),
                value: _flutter,
                onChanged: (value) {
                  setState(() {
                    _flutter = value ?? false;
                    if (_flutter || _android || _ios) {
                      _showExperienceError = false;
                    }
                  });
                },
              ),
              CheckboxListTile(
                title: const Text('Android'),
                value: _android,
                onChanged: (value) {
                  setState(() {
                    _android = value ?? false;
                    if (_flutter || _android || _ios) {
                      _showExperienceError = false;
                    }
                  });
                },
              ),
              CheckboxListTile(
                title: const Text('iOS'),
                value: _ios,
                onChanged: (value) {
                  setState(() {
                    _ios = value ?? false;
                    if (_flutter || _android || _ios) {
                      _showExperienceError = false;
                    }
                  });
                },
              ),
              if (_showExperienceError)
                const Padding(
                  padding: EdgeInsets.only(bottom: 8.0),
                  child: Text(
                    'Please select at least one option',
                    style: TextStyle(color: Colors.red, fontSize: 12),
                  ),
                ),
              const SizedBox(height: 12),
              const Text('Salary'),
              RangeSlider(
                values: _salaryRange,
                min: 0,
                max: 100,
                divisions: 10,
                labels: RangeLabels(
                  '${_salaryRange.start.round()}',
                  '${_salaryRange.end.round()}',
                ),
                onChanged: (RangeValues values) {
                  setState(() {
                    _salaryRange = values;
                  });
                },
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: _verDetalles,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Ver Detalles'),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
