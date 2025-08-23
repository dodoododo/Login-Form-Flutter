import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage()
    );
  }
}

class SignupPage extends StatefulWidget {
  @override
  _SignupPageState createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  String password = "";
  bool isPasswordVisible = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        constraints: BoxConstraints.expand(width: 500),
        color: Colors.white,
        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              width: 70,
              height: 70,
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white),
              child: FlutterLogo(),
            ),

            Container(
              width: 400,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text (
                    "Sign Up",
                    style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: 30),
                  ),
                ],
              ),
            ),

            Container(
              width: 400,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text (
                    "Enter your credentials to continue",
                    style: TextStyle(color: Colors.grey, fontSize: 15),
                  ),
                ],
              ),
            ),

        Padding( //password
          padding: const EdgeInsets.all(5),
          child: SizedBox(
            width: 400,
            height: 50,
            child: TextFormField(
              style: TextStyle(fontSize: 16, color: Colors.black),
              decoration: InputDecoration(
                labelText: "First Name",
                labelStyle: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w400),
              ),
            ),
          ),
        ),

            Padding( //password
              padding: const EdgeInsets.all(5),
              child: SizedBox(
                width: 400,
                height: 50,
                child: TextFormField(
                  style: TextStyle(fontSize: 16, color: Colors.black),
                  decoration: InputDecoration(
                    labelText: "Last Name",
                    labelStyle: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w400),
                  ),
                ),
              ),
            ),

            Padding( //password
              padding: const EdgeInsets.all(5),
              child: SizedBox(
                width: 400,
                height: 50,
                child: TextFormField(
                  style: TextStyle(fontSize: 16, color: Colors.black),
                  decoration: InputDecoration(
                    labelText: "Username",
                    labelStyle: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w400),
                  ),
                ),
              ),
            ),



            buildEmailInput(),


            buildPassword(),

            SizedBox(
              height: 20,
            ),

            buildSignupButton(),

            SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Already Have An Account? ",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginPage()),
                    );
                  },
                  child: Text(
                    "Log In",
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],

            ),
          ],
        ),
      ),
    );
  }
  Widget buildEmailInput() => Padding( //username
    padding: const EdgeInsets.all(1),
    child: SizedBox(
      width: 400,
      height: 50,
      child: TextFormField(
        keyboardType: TextInputType.emailAddress,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "Please input Email";
          }
          final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
          if (!emailRegex.hasMatch(value)) {
            return "Enter a valid email";
          }
          return null;
        },

        style: TextStyle(fontSize: 16, color: Colors.black),
        decoration: InputDecoration(
          labelText: "Email",
          labelStyle: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w400),
        ),
      ),
    ),
  );

  Widget buildPassword() => Padding( //password
    padding: const EdgeInsets.all(5),
    child: SizedBox(
      width: 400,
      height: 50,
      child: TextFormField(
        onChanged: (value) => setState(() {
          this.password = value;
        }),
        onFieldSubmitted: (value) => setState(() {
          this.password = value;
        }),
        style: TextStyle(fontSize: 16, color: Colors.black),
        decoration: InputDecoration(
          suffixIcon: Container(
            margin: EdgeInsets.only(
              right: 3,
            ),
            child: IconButton(icon:
            isPasswordVisible ? Icon(Icons.visibility) : Icon(Icons.visibility_off),
                onPressed: () => {
                  setState(() {
                    isPasswordVisible = !isPasswordVisible;
                  }),
                }
            ),
          ),
          labelText: "Password",
          labelStyle: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w400),
        ),
        obscureText: isPasswordVisible,
      ),
    ),
  );

  Widget buildSignupButton() => ElevatedButton(
    style: ElevatedButton.styleFrom(
      fixedSize: Size(400, 50),
      backgroundColor: Colors.blue,   // button color
      foregroundColor: Colors.white,  // text color
      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
    onPressed: () {},
    child: Text("Sign Up"),
  );
}

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String password = "";
  bool isPasswordVisible = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        constraints: BoxConstraints.expand(width: 500),
        color: Colors.white,
        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              width: 70,
              height: 70,
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white),
              child: FlutterLogo(),
            ),

            Container(
              width: 400,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text (
                    "Log in",
                    style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold, fontSize: 30),
                  ),
                ],
              ),
            ),

            Container(
              width: 400,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text (
                    "Enter your emails and password",
                    style: TextStyle(color: Colors.grey, fontSize: 15),
                  ),
                ],
              ),
            ),



            SizedBox(
              height: 20,
            ),

            buildEmailInput(),


            SizedBox(
              height: 20,
            ),
            buildPassword(),


            SizedBox(
              height: 20,
            ),

            buildLoginButton(),

            SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Don't Have An Account? ",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SignupPage()),
                    );
                  },
                  child: Text(
                    "Sign up",
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],

            ),
          ],
        ),
      ),
    );
  }
  Widget buildEmailInput() => Padding( //username
    padding: const EdgeInsets.all(1),
    child: SizedBox(
      width: 400,
      height: 50,
      child: TextFormField(
        keyboardType: TextInputType.emailAddress,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return "Please input Email";
          }
          final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
          if (!emailRegex.hasMatch(value)) {
            return "Enter a valid email";
          }
          return null;
        },

        style: TextStyle(fontSize: 16, color: Colors.black),
        decoration: InputDecoration(
          labelText: "Email",
          labelStyle: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w400),
        ),
      ),
    ),
  );

  Widget buildPassword() => Padding( //password
    padding: const EdgeInsets.all(5),
    child: SizedBox(
      width: 400,
      height: 50,
      child: TextFormField(
        onChanged: (value) => setState(() {
          this.password = value;
        }),
        onFieldSubmitted: (value) => setState(() {
          this.password = value;
        }),
        style: TextStyle(fontSize: 16, color: Colors.black),
        decoration: InputDecoration(
          suffixIcon: Container(
            margin: EdgeInsets.only(
              right: 3,
            ),
            child: IconButton(icon:
            isPasswordVisible ? Icon(Icons.visibility) : Icon(Icons.visibility_off),
                onPressed: () => {
                  setState(() {
                    isPasswordVisible = !isPasswordVisible;
                  }),
                }
            ),
          ),
          labelText: "Password",
          labelStyle: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w400),
        ),
        obscureText: isPasswordVisible,
      ),
    ),
  );

  Widget buildLoginButton() => ElevatedButton(
    style: ElevatedButton.styleFrom(
      fixedSize: Size(400, 50),
      backgroundColor: Colors.blue,   // button color
      foregroundColor: Colors.white,  // text color
      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => (ProductPage())),
      );
    },
    child: Text("Log In"),
  );
}

class ProductPage extends StatefulWidget {
  @override
  _ProductPageState createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  @override
  Widget build(BuildContext context) {
    // return Scaffold(
    //   body: Container(
    //     color: Colors.white,
    //     constraints: const BoxConstraints.expand(),
    //     child: Stack(
    //       children: <Widget>[
    //         SafeArea(
    //           child: Align (
    //             alignment: Alignment.topLeft,
    //             child: IconButton(
    //               icon: const Icon(Icons.arrow_back),
    //               onPressed: () {
    //                 Navigator.pop(context); // goes back
    //               },
    //             ),
    //           )
    //         ),
    //         Container(
    //           height: 300,
    //           color: Colors.redAccent,
    //         )
    //       ],
    //     ),
    //   )
    // );
    return Scaffold(
      body: Stack(
        children: [
          // Main content
          Container(
            color: Colors.white,
            child: Container(

            ),
          ),

          SafeArea(
            child: Align(
              alignment: Alignment.topLeft,
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.black),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
          ),
        ],
      ),
    );

  }
}