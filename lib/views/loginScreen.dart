import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Loginscreen extends StatelessWidget {
  const Loginscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true, // يسمح بتعديل المساحة عند ظهور الكيبورد
      body: SafeArea(
        child: SingleChildScrollView( // <- جعل الحاوية الخارجية قابلة للتمرير
          padding: const EdgeInsets.all(10), // صحّحت هنا EdgeInsets
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 420), // حد أقصى لعرض المحتوى (جميل على الشاشات العريضة)
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min, // مهم: لا نريد Column يحاول أن يأخذ كل المساحة
                children: [
                  const SizedBox(height: 20),
                  const Text(
                    "Welcome Back, Login \n for Continue !",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Container(
                    height: 150,
                    width: 150,
                    decoration: const BoxDecoration(
                      shape: BoxShape.rectangle,
                      image: DecorationImage(
                        image: AssetImage("assets/images/me.jpg"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  // -------- Form --------
                  Form(
                    child: Column(
                      children: [
                        const SizedBox(height: 8),
                        SizedBox(
                          width: 310,
                          child: TextFormField(
                            keyboardType: TextInputType.emailAddress,
                            decoration: const InputDecoration(
                              prefixIcon: Icon(Icons.email),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.all(Radius.circular(30)),
                              ),
                              label: Text("Email"),
                              hintText: "example@dummy.com",
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: 310,
                          child: TextFormField(
                            obscureText: true,
                            decoration: const InputDecoration(
                              prefixIcon: Icon(Icons.lock),
                              suffixIcon: Icon(Icons.remove_red_eye),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.all(Radius.circular(30)),
                              ),
                              label: Text("Password"),
                              hintText: "*******",
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        // Use Row inside Align to avoid overflow
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              // In a stateless widget we can't change the checkbox state.
                              // For real behaviour convert this widget to StatefulWidget.
                              Checkbox(value: false, onChanged: null),
                              Text("Remember me?"),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: 310,
                          height: 60,
                          child: FilledButton(
                            onPressed: () {},
                            style: ButtonStyle(
                              shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                                RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30.0),
                                ),
                              ),
                              backgroundColor: MaterialStateProperty.all<Color>(Colors.blue),
                            ),
                            child: const Text("Login"),
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Center(child: Text("You can login with ")),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  // Social buttons row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _socialIcon(FontAwesomeIcons.facebook, color: Colors.blue),
                      const SizedBox(width: 10),
                      _socialIcon(FontAwesomeIcons.apple),
                      const SizedBox(width: 10),
                      _socialIcon(FontAwesomeIcons.google, color: Colors.red),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _socialIcon(IconData iconData, {Color? color}) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        color: Colors.grey.shade300,
      ),
      child: IconButton(
        onPressed: () {},
        icon: FaIcon(iconData, size: 40, color: color),
      ),
    );
  }
}
