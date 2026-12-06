import 'package:material_ui/material_ui.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState()=> _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: SizedBox.expand(
      child: Container(
        color: Colors.blue,
        child: Center(
          child: const Text('Hello :D')
        )
      )
    ));
  }
}
