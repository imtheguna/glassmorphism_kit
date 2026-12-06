import 'package:flutter/material.dart';
import 'package:glassmorphism_kit/glassmorphism_kit.dart';

void main() => runApp(const MyApp());

const _white = TextStyle(
  color: Colors.white,
  fontSize: 22,
  fontWeight: FontWeight.bold,
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'glassmorphism_kit',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const DemoHome(),
    );
  }
}

/// A scaffold with a GlassBar, GlassDrawer and a page of glass widgets.
class DemoHome extends StatefulWidget {
  const DemoHome({super.key});

  @override
  State<DemoHome> createState() => _DemoHomeState();
}

class _DemoHomeState extends State<DemoHome> {
  int _taps = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      drawerScrimColor: Colors.black12,
      appBar: GlassBar(
        color: Colors.white,
        colorOpacity: 0.15,
        border: Border(
          bottom: BorderSide(color: Colors.white.withValues(alpha: 0.4)),
        ),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.white),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: const Text('glassmorphism_kit', style: _white),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.settings, color: Colors.white),
          ),
        ],
      ),
      drawer: GlassDrawer(
        color: Colors.white,
        colorOpacity: 0.1,
        padding: const EdgeInsets.fromLTRB(16, 64, 16, 16),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('GlassDrawer', style: _white),
            SizedBox(height: 16),
            ListTile(
              leading: Icon(Icons.home, color: Colors.white),
              title: Text('Home', style: TextStyle(color: Colors.white)),
            ),
            ListTile(
              leading: Icon(Icons.person, color: Colors.white),
              title: Text('Profile', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
      body: Container(
        constraints: const BoxConstraints.expand(),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/4.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Center(
              child: Column(
                spacing: 20,
                children: [
                  const _CreditCard(),
                  const GlassCircle(
                    radius: 140,
                    color: Colors.white,
                    colorOpacity: 0.1,
                    child: Center(child: Text('Circle', style: _white)),
                  ),
                  const GlassCapsule(
                    width: 300,
                    height: 80,
                    color: Colors.white,
                    colorOpacity: 0.1,
                    child: Center(child: Text('Capsule', style: _white)),
                  ),
                  GlassButton(
                    width: 220,
                    height: 64,
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.6),
                    ),
                    onTap: () => setState(() => _taps++),
                    child: Text('Tapped $_taps×', style: _white),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CreditCard extends StatelessWidget {
  const _CreditCard();

  @override
  Widget build(BuildContext context) {
    final text = TextStyle(
      color: Colors.white.withValues(alpha: 0.9),
      fontSize: 22,
    );
    return GlassContainer(
      width: 320,
      height: 190,
      padding: const EdgeInsets.all(20),
      color: Colors.white,
      colorOpacity: 0.15,
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.white.withValues(alpha: 0.25),
          Colors.white.withValues(alpha: 0.02),
        ],
      ),
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colors.white.withValues(alpha: 0.5)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Spacer(),
          Text('2525 1212 1111 0000', style: text),
          const SizedBox(height: 8),
          Text('12/29', style: text),
          const Spacer(),
          Align(
            alignment: Alignment.bottomRight,
            child: Text(
              'VISA',
              style: text.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
