import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class UserForm extends StatelessWidget {
  const UserForm({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<UserDetailsProvider>(context, listen: false);

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          TextField(
            controller: provider.nameController,
            decoration: const InputDecoration(
              labelText: "Name",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: provider.ageController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: "Age",
              border: OutlineInputBorder(),
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              provider.updateName(provider.nameController.text);
              provider.updateAge(
                int.tryParse(provider.ageController.text) ?? 0,
              );
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text("User Details Updated")));
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ThirteenthDay()),
              );
            },
            child: Text("Submit"),
          ),
        ],
      ),
    );
  }
}

class ThirteenthDay extends StatelessWidget {
  const ThirteenthDay({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<UserDetailsProvider>(
      builder: (context, provider, child) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Hi ${provider.userName}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'You are  ${provider.userAge} years old',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class UserDetailsProvider extends ChangeNotifier {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController ageController = TextEditingController();

  int _age = 0;
  String _userName = "Aidan";

  int get userAge => _age;
  String get userName => _userName;

  void updateAge(int age) {
    _age = age;
    notifyListeners();
  }

  void updateName(String name) {
    _userName = name;
    notifyListeners();
  }
}


// https://oneuptime.com/blog/post/2026-02-02-flutter-provider-state-management/view