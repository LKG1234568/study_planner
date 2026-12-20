import 'package:material_ui/material_ui.dart';
import 'database_helper.dart' as db;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await db.initializeDatabase();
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
    
   //replace the old list of three goals
    final List<Map<String, dynamic>> goals = [];

    @override
    void initState() {
      super.initState();
      loadGoals();
    }

    Future<void> loadGoals() async {
      final saved= await db.getGoals();
      if (!mounted) return;
      setState(() {
  
        goals.addAll(saved);
      });
    }

    //logic: add a goal to the list and database
    Future<void> addGoal(String subject,int hours) async {
      final Map<String, dynamic> goal = {
        'subject': subject,
        'hours': hours,
        'done': false,
      };
      final id = await db.insertGoal(goal);
      goal['id'] = id;
      setState(() {
        goals.add(goal);
      });
    }

    //logic:update the done value of a goal in the list and database
    Future<void> toggleGoalCompletion(int index) async {
      final newValue = !goals[index]['done'];
      await db.updateGoal(goals[index]['id'], newValue);
      setState(() {
        goals[index]['done'] = newValue;
      });
    }

    //logic: delete a goal from the list and database
    Future<void> deleteGoal(int index) async {
      await db.deleteGoal(goals[index]['id']);
      setState(() {
        goals.removeAt(index);
      });
    }


    //logic: open the form and wait for the result
    Future<void> openAddGoalScreen() async {
      final result = await Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const AddGoalScreen()),
      );
      if (mounted && result != null && result is Map<String, dynamic>) {
        await addGoal(result['subject'], result['hours']);
      }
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
        //connection floating button
        floatingActionButton:FloatingActionButton(
          onPressed: openAddGoalScreen,
          child: const Icon(Icons.add),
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

  //static:second screen shell
  class AddGoalScreen extends StatefulWidget{
    const AddGoalScreen({super.key});
    @override
    State<AddGoalScreen> createState() => _AddGoalScreenState();

  }

  class _AddGoalScreenState extends State<AddGoalScreen>{
    //logic: controllers and error message
    final TextEditingController subjectController = TextEditingController();
    final TextEditingController hoursController = TextEditingController();
    String? subjectError;
    String? hoursError;
    //logic: validate,then send the goalback
    void saveGoal(){
      final subject = subjectController.text.trim();
      final hours=int.tryParse(hoursController.text.trim());

      setState(() {
        subjectError = subject.isEmpty ? 'Subject cannot be empty' : null;
        hoursError = (hours == null || hours <= 0) ? 'Hours must be a positive number' : null;
      });
      if(subjectError==null && hoursError==null){
        Navigator.pop(context, {"subject": subject, "hours": hours});
      }
    }
    //logic:free the controllers
    @override
    void dispose() {
      subjectController.dispose();
      hoursController.dispose();
      super.dispose();
    }

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Add New Goal'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                controller: subjectController,
                decoration: InputDecoration(
                  labelText: 'Subject',
                  errorText: subjectError,
                ),
              ),
              TextField(
                controller: hoursController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Hours',
                  errorText: hoursError,
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: saveGoal,
                child: const Text('Save Goal'),
              ),
            ],
          ),
        ),
      );
    }
  }
