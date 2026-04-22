import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: StudentForm()));

class StudentForm extends StatefulWidget {
  const StudentForm({super.key});

  @override
  State<StudentForm> createState() => _StudentFormState();
}

class _StudentFormState extends State<StudentForm> {
  // Form Controllers and State
  final _nameController = TextEditingController();
  final _fatherNameController = TextEditingController();
  String _gender = 'Male';
  final List<String> _selectedSkills = [];
  String _selectedCity = 'New York';

  final List<String> _cities = ['New York', 'London', 'Tokyo', 'Berlin'];
  final List<String> _skillOptions = ['Flutter', 'Python', 'UI/UX', 'Node.js'];
  final _formkey= GlobalKey<FormState>();

  // --- 3. Custom Functions for Reusable Widgets ---
  
  Widget _buildTextField(String label, TextEditingController controller) {
    return Form(key:_formkey,
    child: 
    Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(                                                   /////
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          
        ),
        validator:(value){
          if (value==null||value.isEmpty)
          {return"Enter name";}
          return null;
        }
      ),
    )
    );
  }
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0, bottom: 8.0),
      child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Registration')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTextField('Name', _nameController),
              
              _buildTextField('Father Name', _fatherNameController),
          
              _buildSectionTitle('Gender'),
              Row(
                children: [
                  Radio(value: 'Male', groupValue: _gender, onChanged: (val) => setState(() => _gender = val!)),
                  const Text('Male'),
                  Radio(value: 'Female', groupValue: _gender, onChanged: (val) => setState(() => _gender = val!)),
                  const Text('Female'),
                ],
              ),
              _buildSectionTitle('Skills'),
              Wrap(
                children: _skillOptions.map((skill) => Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Checkbox(
                      value: _selectedSkills.contains(skill),
                      onChanged: (bool? value) {
                        setState(() {
                          value! ? _selectedSkills.add(skill) : _selectedSkills.remove(skill);
                        });
                      },
                    ),
                    Text(skill),
                  ],
                )).toList(),
              ),
              _buildSectionTitle('City'),
              DropdownButton<String>(
                value: _selectedCity,
                isExpanded: true,
                items: _cities.map((city) => DropdownMenuItem(value: city, child: Text(city))).toList(),
                onChanged: (val) => setState(() => _selectedCity = val!),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(padding: const EdgeInsets.all(15)),
                  onPressed: () {
                    if(_formkey.currentState!.validate())// --- 2. Navigator.push to ResultScreen ---
                   { Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ResultScreen(
                          name: _nameController.text,
                          fatherName: _fatherNameController.text,
                          gender: _gender,
                          skills: _selectedSkills,
                          city: _selectedCity,
                        ),
                      ),
                    );}
                    else{Paint;"info missing";}
                  },
                  child: const Text('Submit Data'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
// --- Result Screen ---
class ResultScreen extends StatelessWidget {
  final String name, fatherName, gender, city;
  final List<String> skills;
  const ResultScreen({
    super.key, required this.name, required this.fatherName, 
    required this.gender, required this.skills, required this.city
  }
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Profile')),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(20),
          elevation: 5,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircleAvatar(radius: 40, child: Icon(Icons.person, size: 50)),
                const Divider(height: 30),
                _infoRow('Name', name),
                _infoRow('Father', fatherName),
                _infoRow('Gender', gender),
                _infoRow('City', city),
                _infoRow('Skills', skills.isEmpty ? 'None' : skills.join(', ')),
              ],
            ),
          ),
        ),
      ),
    );
  }
  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('$label:', style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(value),
        ],
      ),
    );
  }
}
