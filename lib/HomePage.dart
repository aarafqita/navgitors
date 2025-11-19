import 'package:flutter/material.dart';
import 'TowPage.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  TextEditingController _controller1 = TextEditingController();
  TextEditingController _controller2 = TextEditingController();
  late String controller3;

  void _log1() {
    setState(() {
      _controller2.text = _controller1.text;
    });
  }

  void navgitor1() {
    Navigator.push(
        context,
        MaterialPageRoute(builder: (context) =>
            TowPage(
                name: _controller1.text
            ))
    );
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(" home page"),),
      body: Column(
        children: [
          SizedBox(height: 50,),
          TextField(
            decoration: InputDecoration(
              labelText: 'Enter the name',
              hintText: '',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(50.0),

              ),

            ),
            controller: _controller1,
          ),
          SizedBox(height: 50,),
          TextField(
            decoration: InputDecoration(
              labelText: 'Enter the name',
              hintText: '',
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30.0)
              ),

            ),
            controller: _controller2,
            readOnly: true,
          ),
          SizedBox(height: 20,),
          ElevatedButton(
              onPressed: () {
                _log1();
              },
              child: Text("submit")
          ),
          SizedBox(height: 20,),
          ElevatedButton(
            onPressed: () {
              navgitor1();
            }, child: Text('navgitor to tow page'),
          ),
          SizedBox(height: 20,),

        ],
      ),

    );
  }


}

