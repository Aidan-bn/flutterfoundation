import 'package:flutter/material.dart';

class TwelvethDay extends StatefulWidget {
  const TwelvethDay({super.key});

  @override
  State<TwelvethDay> createState() => _TwelvethDayState();
}

class LoginData {
  String userName = "";
  String password = "";
}

class _TwelvethDayState extends State<TwelvethDay> {
  final LoginData _loginData = LoginData();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  var _checkboxValue = false;
  var _switchValue = false;
  var _sliderValue = .5;
  var _radioValue = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Forms"), centerTitle: true),
      body: Container(
        padding: EdgeInsets.fromLTRB(100, 20, 100, 10),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter username";
                  }
                  return null;
                },
                onSaved: (value) {
                  _loginData.userName = value ?? "";
                },
                decoration: InputDecoration(
                  hintText: "none@none.com",
                  labelText: "Username",
                  focusedBorder: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 10),
              TextFormField(
                obscureText: true,
                validator: (value) {
                  if (value == null || value.length < 10) {
                    return "Password must be >=10 in length";
                  }
                  return null;
                },
                onChanged: (String inValue) {
                  _loginData.password = inValue;
                },
                decoration: InputDecoration(
                  hintText: "Password",
                  labelText: "Password",
                  focusedBorder: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 30),
              ElevatedButton.icon(
                icon: Icon(Icons.send_outlined),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    print("Username: ${_loginData.userName}");
                    print("Password: ${_loginData.password}");
                  }
                },
                label: Text("Send"),
              ),
              CheckboxListTile(
                controlAffinity: ListTileControlAffinity.leading, //box to left
                title: Text("Accept terms and conditon"),
                onChanged: (value) {
                  setState(() {
                    _checkboxValue = value!;
                  });
                },
                checkColor: Colors.blue,
                value: _checkboxValue,
              ),
              Switch(
                value: _switchValue,
                onChanged: (value) {
                  setState(() {
                    _switchValue = value;
                  });
                },
              ),
              Slider(
                min: 0,
                max: 10,
                value: _sliderValue,
                onChanged: (value) {
                  setState(() {
                    _sliderValue = value;
                  });
                },
              ),

              RadioListTile<int>(
                title: Text("Try option one"),
                value: 1,
                groupValue: _radioValue,
                onChanged: (value) {
                  setState(() {
                    _radioValue = value!;
                  });
                },
              ),

              RadioListTile<int>(
                title: Text("Try option 2"),
                value: 2,
                groupValue: _radioValue,
                onChanged: (value) {
                  setState(() {
                    _radioValue = value!;
                  });
                },
              ),
              //  Dismissible(
              //   key: GlobalKey(),
              //  onDismissed: (direction){print("Godbye");},
              //   child: Container(
              //     color: Colors.blue,
              //     width: 100,
              //     height: 30,
              //     )
              //  )
              Dismissible(
                key: const ValueKey("blueBox"),
                direction: DismissDirection.horizontal,
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.only(left: 20),
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                secondaryBackground: Container(
                  color: Colors.green,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  child: const Icon(Icons.archive, color: Colors.white),
                ),
                onDismissed: (direction) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Item dismissed")),
                  );
                },
                child: Container(
                  width: double.infinity,
                  height: 60,
                  color: Colors.blue,
                  alignment: Alignment.center,
                  child: const Text(
                    "Swipe me",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
