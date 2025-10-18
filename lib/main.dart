import 'package:flutter/material.dart';

void main() {
  runApp(ProfileApp());
}

class ProfileApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ProfileApp',
      home: ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatefulWidget {
  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController _nameController = TextEditingController();
  String? _validationMessage;
  String _displayName = "Farhan Ahmad"; // <-- initially shown name

  @override
  Widget build(BuildContext context) {
    // Detect screen orientation
    Orientation orientation = MediaQuery.of(context).orientation;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile Screen'),
        backgroundColor: Colors.teal,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Profile Picture
              CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage('assets/farhan.jpg'),
                // child: Icon(Icons.person, size: 60),
              ),
              const SizedBox(height: 16),

              // RichText for name & email
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: '$_displayName\n', // <-- dynamic name
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Row with buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Followed!')),
                      );
                    },
                    child: const Text('Follow'),
                  ),
                  const SizedBox(width: 16),
                  TextButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Message Sent!')),
                      );
                    },
                    child: const Text('Message'),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Container with background color and padding for description
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  "Flutter enthusiast, passionate about mobile development and UI design. Always eager to learn new things!",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
              ),
              const SizedBox(height: 20),

              // TextField with validation
              TextField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: 'Enter Username',
                  border: const OutlineInputBorder(),
                  errorText: _validationMessage,
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    if (_nameController.text.isEmpty) {
                      _validationMessage = 'Username cannot be empty!';
                    } else {
                      _validationMessage = null;
                      _displayName = _nameController.text; // <-- update name here
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Username updated to: $_displayName')),
                      );
                    }
                  });
                },
                child: const Text('Validate'),
              ),
              const SizedBox(height: 20),

              // Orientation display
              Text(
                'Current Orientation: ${orientation == Orientation.portrait ? 'Portrait' : 'Landscape'}',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
