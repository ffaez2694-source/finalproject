import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController _controller = TextEditingController();
  TextEditingController _controller2 = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  Future<void> saveName() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString("username", _controller.text);
    await prefs.setString("password", _controller2.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin:
                  EdgeInsets.only(left: 80, right: 80, top: 170, bottom: 20),
              child: Image.asset(
                "images/0.png",
                width: 170,
                height: 170,
              ),
            ),
            Form(
              key: formKey,
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(10),
                    child: TextFormField(
                      style: TextStyle(
                          color: Color.fromARGB(255, 89, 112, 6),
                          fontWeight: FontWeight.bold),
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.person),
                        prefixIconColor: Color.fromARGB(255, 89, 112, 6),
                        fillColor: const Color.fromARGB(255, 231, 236, 213),
                        filled: true,
                        hintText: "Enter Username",
                        hintStyle: TextStyle(
                          color: Color.fromARGB(255, 89, 112, 6),
                          fontWeight: FontWeight.bold,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(
                            color: Color.fromARGB(255, 152, 189, 19),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(
                            color: Color.fromARGB(255, 152, 189, 19),
                          ),
                        ),
                      ),
                      controller: _controller,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "الرجاء إدخال اسم المستخدم";
                        }
                        return null;
                      },
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.all(10),
                    child: TextFormField(
                      keyboardType: TextInputType.number,
                      style: TextStyle(
                          color: Color.fromARGB(255, 89, 112, 6),
                          fontWeight: FontWeight.bold),
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.lock),
                        prefixIconColor: Color.fromARGB(255, 89, 112, 6),
                        fillColor: const Color.fromARGB(255, 231, 236, 213),
                        filled: true,
                        hintText: "Enter Password",
                        hintStyle: TextStyle(
                          color: Color.fromARGB(255, 89, 112, 6),
                          fontWeight: FontWeight.bold,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(
                            color: Color.fromARGB(255, 152, 189, 19),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(
                            color: Color.fromARGB(255, 152, 189, 19),
                          ),
                        ),
                      ),
                      controller: _controller2,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "الرجاء إدخال كلمة المرور";
                        }
                        if (value.length != 4) {
                          return "يجب أن تكون كلمة المرور 4 أرقام";
                        }
                        if (!RegExp(r'^[0-9]{4}$').hasMatch(value)) {
                          return "كلمة المرور يجب أن تحتوي على أرقام فقط";
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(164, 73, 151, 42),
                foregroundColor: Colors.white,
                textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                padding: EdgeInsets.symmetric(horizontal: 100, vertical: 15),
              ),
              onPressed: () async {
                if (formKey.currentState!.validate()) {
                  await saveName();
                  Navigator.pushReplacementNamed(context, '/Nav');
                }
              },
              child: const Text("Login"),
            ),
            SizedBox(height: 50),
            Row(
              children: [
                Expanded(child: Divider()),
                Text(
                  "DreamSpace",
                  style: TextStyle(
                    color: Color.fromARGB(255, 89, 112, 6),
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                  ),
                ),
                Expanded(child: Divider()),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
