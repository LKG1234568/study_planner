import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MyApp());
}
//static:root widget
  class MyApp extends StatelessWidget {
   const MyApp({super.key});
    @override
    Widget build(BuildContext context) {
      return MaterialApp(
        title: 'My Study Planner',
        home: const HomeScreen(),
      );
    }
  }

//Static home screen
  class HomeScreen extends StatelessWidget {
    const HomeScreen({super.key});
    @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('My Study Planner'),
        ),
       
        body: Column(
          children: [
            //static heading
            Text("Lecter we are expecting 10 out of then for this phase"),
            //static goal card
            Card(
              child: ListTile(
                title: Text("Advance Mobile Application"),
                subtitle: Text("object and class during 3 hours"),
              ),
            ),
            //static goal card1
             Card(
              child: ListTile(
                title: Text("Advance Mobile Application"),
                subtitle: Text("inheritance and encapsulation during 3 hours"),
              ),
            ),
            //static goal card2
             Card(
              child: ListTile(
                title: Text("Advance Mobile Application"),
                subtitle: Text("Abstraction and polymorphism during 3 hours"),
              ),
            ),
          ],
        ),
        //static floating button
        floatingActionButton:FloatingActionButton(
          onPressed: (){},
          child: Icon(Icons.add),
        ),
      );
    }
  }
