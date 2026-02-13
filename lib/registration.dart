import 'package:database_integration/global.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});
  @override
  State<RegistrationPage> createState() => _RegistrationPage();
}

class _RegistrationPage extends State<RegistrationPage> {
  final _formkey = GlobalKey<FormState>();
  TextEditingController _namecontroller = TextEditingController();
  TextEditingController _emailcontroller = TextEditingController();
  TextEditingController _passwordcontroller = TextEditingController();
  TextEditingController _phonecontroller = TextEditingController();
  List<String> courselist = [];
  bool javaischecked = false;
  bool pythonischecked = false;
  bool reactischecked = false;
  bool angularischecked = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: Text("Registration"),
      ),
      body: Form(
        key: _formkey,
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Container(
            padding: EdgeInsets.only(left: 20, right: 20, top: 50),
            decoration: BoxDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                commontextfield(hinttext: "Enter name", controller: _namecontroller),
                SizedBox(height: 10),
                commontextfield(hinttext: "Enter email", controller: _emailcontroller),
                SizedBox(height: 10),
                commontextfield(hinttext: "Enter password", controller: _passwordcontroller),
                SizedBox(height: 10),
                SizedBox(
                  height: 10,
                ),
                Text(
                  "Select Course",
                  style: TextStyle(fontSize: 16),
                ),
                Row(
                  children: [
                    Expanded(
                      child: CheckboxListTile(
                          title: Text("Java"),
                          activeColor: Colors.yellow,
                          value: javaischecked,
                          onChanged: (val) {
                            setState(() {
                              javaischecked = val!;
                              courselist.add('java');
                            });
                          }),
                    ),
                    Expanded(
                        child: CheckboxListTile(
                            title: Text("Python"),
                            value: pythonischecked,
                            onChanged: (val) {
                              setState(() {
                                pythonischecked = val!;
                                courselist.add('Python');
                              });
                            })),
                    //Expanded(child: CheckboxListTile(title: Text("Python"), value: true, onChanged: (val) {})),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: CheckboxListTile(
                          title: Text("React"),
                          activeColor: Colors.yellow,
                          value: reactischecked,
                          onChanged: (val) {
                            setState(() {
                              reactischecked = val!;
                              courselist.add('React');
                            });
                          }),
                    ),
                    Expanded(
                        child: CheckboxListTile(
                            title: Text("Angular"),
                            value: angularischecked,
                            onChanged: (val) {
                              setState(() {
                                angularischecked = true;
                                courselist.add('Angular');
                              });
                            })),
                    //Expanded(child: CheckboxListTile(title: Text("Python"), value: true, onChanged: (val) {})),
                  ],
                ),
                SizedBox(height: 10),
                commontextfield(hinttext: 'number', controller: _phonecontroller),
                SizedBox(
                  height: 20,
                ),
                Center(
                  child: SizedBox(
                    width: 200,
                    child: FloatingActionButton(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      disabledElevation: 0,
                      onPressed: () {
                        savedata(context: context);
                      },
                      child: Text(
                        "Submit",
                        style: TextStyle(fontFamily: 'Inter', fontSize: 18),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
    // TODO: implement build
    //throw UnimplementedError();
  }

  void savedata({required context}) async {
    String name = _namecontroller.text;
    String email = _emailcontroller.text;
    String password = _passwordcontroller.text;
    String number = _phonecontroller.text;
    String course = courselist.toString();

    /*------------------get location from phone-------------*/
    var databasepath = await getDatabasesPath();
    print("database:${databasepath}");
    String path = join(databasepath, 'demo.db');
    print("new path${path}");
    /*------------------Open database-----------------------*/
    Database database = await openDatabase(path, version: 1, onCreate: (Database db, int version) async {
      await db.execute('CREATE TABLE Register(id INTEGER PRIMARY KEY,name TEXT,email TEXT,password VARCHAR,course TEXT,number TEXT)');
    });
    await database.insert(
      'Register',
      {'name': name, 'email': email, 'password': password, 'course': course, 'number': number},
    );
    List<Map> list = await database.rawQuery('SELECT * FROM Register');
    print(list);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("name:${name},email:${email},password:${password},number:${number},courses:${course}")));
  }
}
