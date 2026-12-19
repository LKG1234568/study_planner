import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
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
  class HomeScreen extends StatefulWidget {
    const HomeScreen({super.key});
    @override
    State<HomeScreen> createState() => _HomeScreenState();
  }

  class _HomeScreenState extends State<HomeScreen> {
    
    final List<Map<String,dynamic>> goals=[
      {"subject": "Advance Mobile Application:Objects and Classes", "hours": 3, "done": false},
      {"subject": "Advance Mobile Application:Inheritance and Encapsulation", "hours": 3, "done": false},
      {"subject": "Advance Mobile Application:Abstraction and Polymorphism", "hours": 3, "done": false},
    ];

    void toggleGoalCompletion(int index) {
      setState(() {
        goals[index]['done'] = !goals[index]['done'];
      });
    }
    
    void deleteGoal(int index) {
      setState(() {
        goals.removeAt(index);
      });
    }

    void addGoal(String subject, int hours) {
      setState(() {
        goals.add({"subject": subject, "hours": hours, "done": false});
      });
    }

    //logic:statistics, computed from the data
    int get totalHours => 
    goals.fold(0, (sum, goal) => sum + (goal['hours'] as int));

    int get completedGoals =>
        goals.where((goal) => goal['done'] as bool).length;

    int get remainingGoals => goals.length - completedGoals;

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('My Study Planner'),
        ),

        body: Column(
          children: [

        //connection: the cards read the statistics getters
        Row(children: [
          Expanded(child: StatCard(title: 'Total Hours', value: '$totalHours')),
          Expanded(child: StatCard(title: 'Completed Goals', value: '$completedGoals')),
          Expanded(child: StatCard(title: 'Remaining Goals', value: '$remainingGoals'))
      ],
      ),

            //static heading
           const Text("My Study Goals"),
            //static goal card
            Expanded(
              child: goals.isEmpty
                  ? const Center(child: Text('No goals, add some!'))
              : ListView.builder(
                itemCount: goals.length,
                itemBuilder: (context, index) {
                  final goal = goals[index];
                  return Card(
                    child: ListTile(
                      leading: Checkbox(
                        value: goal['done'],
                        onChanged: (value) {
                          toggleGoalCompletion(index);
                        },
                      ),
                      title:Text(
                        goal['subject'],
                        style: TextStyle(
                          decoration: goal['done'] ? TextDecoration.lineThrough : TextDecoration.none,
                        ),
                      ),
                      subtitle: Text('${goal['hours']} hours'),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () {
                          deleteGoal(index);
                        },
                      ),
                    ),
                  );
                },
              )
            )
          ],
        ),
        //static floating button
        floatingActionButton:FloatingActionButton(
          onPressed: (){
            addGoal("Sample Goal", 3);
          },
          child: Icon(Icons.add),
        ),
      );
    }
  }
  //static: reusable card, used three times
  class StatCard extends StatelessWidget {
    final String title;
    final String value;

    const StatCard({super.key, required this.title, required this.value});

    @override
    Widget build(BuildContext context) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children:[
              Text(title,textAlign: TextAlign.center, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      );
    }
  }
