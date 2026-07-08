import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

String savedUsername = "";
String savedPassword = "";

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RegistrationForm(),
    );
  }
}

//---------------- Registration Page ----------------//

class RegistrationForm extends StatefulWidget {
  @override
  State<RegistrationForm> createState() => _RegistrationFormState();
}

class _RegistrationFormState extends State<RegistrationForm> {
  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  String gender = "Male";
  bool agree = false;
  bool notification = false;
  double age = 18;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,

      appBar: AppBar(
        title: Text(
          "Registration Form",
          style: TextStyle(fontSize: 26),
        ),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),

        child: Card(
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          child: Padding(
            padding: EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Center(
                  child: Text(
                    "Create Account",
                    style: TextStyle(
                      fontSize: 30,
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                SizedBox(height: 25),

                TextField(
                  controller: usernameController,
                  style: TextStyle(fontSize: 20),
                  decoration: InputDecoration(
                    labelText: "Username",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    prefixIcon: Icon(Icons.person),
                  ),
                ),

                SizedBox(height: 20),

                TextField(
                  controller: passwordController,
                  obscureText: true,
                  style: TextStyle(fontSize: 20),
                  decoration: InputDecoration(
                    labelText: "Password",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    prefixIcon: Icon(Icons.lock),
                  ),
                ),

                SizedBox(height: 20),

                Text(
                  "Gender",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Row(
                  children: [
                    Radio(
                      value: "Male",
                      groupValue: gender,
                      onChanged: (value) {
                        setState(() {
                          gender = value.toString();
                        });
                      },
                    ),
                    Text("Male", style: TextStyle(fontSize: 18)),

                    Radio(
                      value: "Female",
                      groupValue: gender,
                      onChanged: (value) {
                        setState(() {
                          gender = value.toString();
                        });
                      },
                    ),
                    Text("Female", style: TextStyle(fontSize: 18)),
                  ],
                ),

                CheckboxListTile(
                  title: Text(
                    "I Agree to Terms",
                    style: TextStyle(fontSize: 18),
                  ),
                  value: agree,
                  onChanged: (value) {
                    setState(() {
                      agree = value!;
                    });
                  },
                ),

                SwitchListTile(
                  title: Text(
                    "Receive Notifications",
                    style: TextStyle(fontSize: 18),
                  ),
                  value: notification,
                  onChanged: (value) {
                    setState(() {
                      notification = value;
                    });
                  },
                ),

                Text(
                  "Age : ${age.round()}",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Slider(
                  value: age,
                  min: 18,
                  max: 60,
                  divisions: 42,
                  label: age.round().toString(),
                  onChanged: (value) {
                    setState(() {
                      age = value;
                    });
                  },
                ),

                SizedBox(height: 20),

                Center(
                  child: SizedBox(
                    width: 220,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {

                        savedUsername = usernameController.text;
                        savedPassword = passwordController.text;

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => LoginPage(),
                          ),
                        );
                      },

                      child: Text(
                        "Register",
                        style: TextStyle(fontSize: 20),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

//---------------- Login Page ----------------//

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  TextEditingController userController = TextEditingController();
  TextEditingController passController = TextEditingController();

  String message = "";

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.green.shade50,

      appBar: AppBar(
        title: Text(
          "Login",
          style: TextStyle(fontSize: 26),
        ),
        backgroundColor: Colors.green,
        centerTitle: true,
      ),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Card(
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          child: Padding(
            padding: EdgeInsets.all(20),

            child: Column(
              children: [

                SizedBox(height: 20),

                Text(
                  "Login Here",
                  style: TextStyle(
                    fontSize: 28,
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 30),

                TextField(
                  controller: userController,
                  style: TextStyle(fontSize: 20),
                  decoration: InputDecoration(
                    labelText: "Username",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                  ),
                ),

                SizedBox(height: 20),

                TextField(
                  controller: passController,
                  obscureText: true,
                  style: TextStyle(fontSize: 20),
                  decoration: InputDecoration(
                    labelText: "Password",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.lock),
                  ),
                ),

                SizedBox(height: 30),

                SizedBox(
                  width: 200,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {

                      if (userController.text == savedUsername &&
                          passController.text == savedPassword) {

                        setState(() {
                          message = "✅ Valid Login";
                        });

                      } else {

                        setState(() {
                          message = "❌ Invalid Username or Password";
                        });

                      }

                    },

                    child: Text(
                      "Login",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                ),

                SizedBox(height: 30),

                Text(
                  message,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: message.contains("Valid")
                        ? Colors.green
                        : Colors.red,
                  ),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}