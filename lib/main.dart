import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class BorderRadiusProvider with ChangeNotifier {
  double _topLeft = 0.0;
  double _topRight = 0.0;
  double _bottomLeft = 0.0;
  double _bottomRight = 0.0;


  double get topLeft => _topLeft;
  double get topRight => _topRight;
  double get bottomLeft => _bottomLeft;
  double get bottomRight => _bottomRight;

  void setTopLeft(double value) {
    _topLeft = value;
    notifyListeners();
  }

  void setTopRight(double value) {
    _topRight = value;
    notifyListeners();
  }

  void setBottomLeft(double value) {
    _bottomLeft = value;
    notifyListeners();
  }

  void setBottomRight(double value) {
    _bottomRight = value;
    notifyListeners();
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ChangeNotifierProvider(
        create: (_) => BorderRadiusProvider(),
        child: const HomePage(),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Flutter Demo Home Page"),
        backgroundColor: Colors.blue[100],
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Center(
                child: BlueBoxWidget(),
              ),
            ),
            Divider(thickness: 2),
            Padding(
              padding: EdgeInsets.all(16.0),
              child: RadiusSlidersWidget(),
            ),
          ],
        ),
      ),
    );
  }
}

class BlueBoxWidget extends StatelessWidget {
  const BlueBoxWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<BorderRadiusProvider>();

    return Container(
      width: 150,
      height: 150,
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(state.topLeft),
          topRight: Radius.circular(state.topRight),
          bottomLeft: Radius.circular(state.bottomLeft),
          bottomRight: Radius.circular(state.bottomRight),
        ),
      ),
    );
  }
}

class RadiusSlidersWidget extends StatelessWidget {
  const RadiusSlidersWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<BorderRadiusProvider>();
    final provider = context.read<BorderRadiusProvider>();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildSlider("Top Left", state.topLeft, (v) => provider.setTopLeft(v)),
        _buildSlider("Top Right", state.topRight, (v) => provider.setTopRight(v)),
        _buildSlider("Bottom Left", state.bottomLeft, (v) => provider.setBottomLeft(v)),
        _buildSlider("Bottom Right", state.bottomRight, (v) => provider.setBottomRight(v)),
      ],
    );
  }

  Widget _buildSlider(String label, double value, ValueChanged<double> onChanged) {
    return Row(
      children: [
        SizedBox(
          width: 100,
          child: Text("$label:\n${value.toInt()}", style: const TextStyle(fontSize: 12)),
        ),
        Expanded(
          child: Slider(
            value: value,
            min: 0,
            max: 75,
            activeColor: Colors.blue,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}