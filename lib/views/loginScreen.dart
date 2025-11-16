import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Loginscreen extends StatelessWidget {
  const Loginscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(10),
          child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Welcome Back, Login \n for Continue !",style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold
              ),
              textAlign: TextAlign.center,),
              Container(
                height: 150,
                width: 150,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/images/me.jpg"),
                    fit: BoxFit.cover,
                  )),
                ),
               SizedBox(height: 10,),
              Form(
                child: Center(
                  child: Column(
                  
                    children: [
                      SizedBox(
                        width: 310,
                        child: TextFormField(
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.email),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.all(Radius.circular(30)),
                            ),
                            label: Text("Email"),
                            hint: Text("example@dummy.com"),
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      SizedBox(
                        width: 310,
                        child: TextFormField(
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.lock),
                            suffixIcon: Icon(Icons.remove_red_eye),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.all(Radius.circular(30)),
                            ),
                            label: Text("Password"),
                            hint: Text("*******"),
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      Row(
                        children: [
                          Checkbox(value: false, onChanged: (value) {}),
                          Text("Remember me?"),
                        ],
                      ),
                      SizedBox(height: 20),
                      SizedBox(
                        width: 310,
                        height: 60,
                        child: FilledButton(onPressed: () {},style: ButtonStyle(
                          shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30.0),
                            ),
                          ),backgroundColor: MaterialStateProperty.all<Color>(Colors.blue )
                        ), child: Text("Login"),),
                      ),
                      SizedBox(height: 10),
                      Center(child: Text("You can login with ")),
           ],
                  ),
                ),
              ),
                               SizedBox(height: 10,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                           Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: Colors.grey.shade300,
                            ),
                            child: IconButton(
                              onPressed: () {},
                              icon: FaIcon(FontAwesomeIcons.facebook, size: 40,color: Colors.blue,),
                            ),
                          ),
                         SizedBox(width: 10,),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: Colors.grey.shade300,
                            ),
                            child: IconButton(
                              onPressed: () {},
                              icon: FaIcon(FontAwesomeIcons.apple, size: 40),
                            ),
                          ),
                          SizedBox(width: 10,),
                        Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50),
                              color: Colors.grey.shade300,
                            ),
                            child: IconButton(
                              onPressed: () {},
                              icon: FaIcon(FontAwesomeIcons.google, size: 40,color: Colors.red,),
                            ),
                          ),
                         
                        ],
                      ),
              
            ],
          ),
        ),
      ),
    );
  }
}
