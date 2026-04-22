import 'package:flutter/material.dart';
import 'package:myapp/studentBio.dart';

class MyForm extends StatefulWidget {
  MyForm({super.key});
  @override
  State<MyForm> createState() => _MyForm();
}

class _MyForm extends State<MyForm> {
  final fkey = GlobalKey<FormState>();
  TextEditingController fnamecontroller = TextEditingController();
  String degree = '';
  String name = '';
  bool flutter = false;
  bool php = false;
  String skillError = '';
  List<String> cities = [
    'Peshawar',
    'Karachi',
    'Melbourne',
    'Islamabad',
    'Faislabad',
    'Kharian',
    'Multan',
    'Sialkot',
    'Kalarkahar',
    'Quetta',
    'Lahore',
  ];
  String selectedCity = 'Peshawar';
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        
      ),

      body: SingleChildScrollView(
        child: Form(
          key: fkey,
          child: Column(
            children: [
              TextFormField(
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter your name";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(100),
                    borderSide: BorderSide(color: Colors.amber),
                  ),
                  labelText: "Enter your name",
                ),
                controller: fnamecontroller,
              ),
              Text("Enter your degree "),
              RadioListTile(
                value: "MS",
                groupValue: degree,
                title: Text("MS"),
                onChanged: (value) {
                  setState(() {
                    degree = value!;
                  });
                },
              ),
              RadioListTile(
                value: "BS",
                groupValue: degree,
                title: Text("BS"),
                onChanged: (value) {
                  setState(() {
                    degree = value!;
                  });
                },
              ),
              RadioListTile(
                value: "Intermediate",
                groupValue: degree,
                title: Text("Intermediate"),
                onChanged: (value) {
                  setState(() {
                    degree = value!;
                  });
                },
              ),
              RadioListTile(
                value: "Matric",
                groupValue: degree,
                title: Text("Matric"),
                onChanged: (value) {
                  setState(() {
                    degree = value!;
                  });
                },
              ),
              const SizedBox(),
              CheckboxListTile(
                title: Text('Flutter'),
                value: flutter,
                onChanged: (value) {
                  setState(() {
                    flutter = value!;
                  });
                },
              ),
              CheckboxListTile(
                title: Text('php'),
                value: php,
                onChanged: (value) {
                  setState(() {
                    php = value!;
                  });
                },
              ),
              Text(skillError),

              DropdownButtonFormField(
                value: selectedCity,
                items: cities.map((city) {
                  return DropdownMenuItem(child: Text(city), value: city);
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedCity = value!;
                  });
                },
              ),
              Container(
                child: ElevatedButton(
                  onPressed: () {
                    if (fkey.currentState!.validate()) {
                      name = fnamecontroller.text;

                      if (php || flutter) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return StudentBio(
                                name: name,
                                degree: degree,
                                skills: php,
                                selectedCity: selectedCity,
                              );
                            },
                          ),
                        );
                      } else {
                        setState(() {
                          skillError = 'Enter atleast one skill';
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Select one skill"),
                          backgroundColor: Colors.deepOrange,
                          
                          ),
                        );
                      }
                    } else {
                      print("Info missing ❌");
                    }
                  },

                  child: Text("Sumbit"),
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                ),
                padding: EdgeInsets.all(12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
