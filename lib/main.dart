import 'package:flutter/material.dart';
import 'dart:async';


void main() {
  runApp(const MyApp());
}
Timer? autoClickTimer;

final List<Map<String, dynamic>> upgrades = [
  {'name': 'Double Click', 'basePrice': 100, 'currentPrice': 100, 'priceMult': 1.10, 'power': 1, 'type': 'click'},
  {'name': 'More Clicks', 'basePrice': 1000, 'currentPrice': 1000, 'priceMult': 1.25, 'power': 5, 'type': 'click'},
  {'name': 'Even More Clicks', 'basePrice': 5000, 'currentPrice': 5000, 'priceMult': 1.25, 'power': 25, 'type': 'click'},
  {'name': 'One Hundred Clicks', 'basePrice': 10000, 'currentPrice': 10000, 'priceMult': 1.25, 'power': 100, 'type': 'click'},
  {'name': 'Five Hundred Ci-Clicks', 'basePrice': 25000, 'currentPrice': 25000, 'priceMult': 1.25, 'power': 500, 'type': 'click'},
  {'name': 'A F*** ton More Clicks', 'basePrice': 100000, 'currentPrice': 100000, 'priceMult': 1.50, 'power': 1000, 'type': 'click'},

  {'name': 'Auto Clicker 1', 'basePrice': 750, 'currentPrice': 750, 'priceMult': 1.15, 'power': 1, 'type': 'auto'},
  {'name': 'Auto Clicker 2', 'basePrice': 3000, 'currentPrice': 3000, 'priceMult': 1.25, 'power': 5, 'type': 'auto'},
  {'name': 'Auto Clicker 3', 'basePrice': 7000, 'currentPrice': 7000, 'priceMult': 1.25, 'power': 10, 'type': 'auto'},
  {'name': 'Auto Clicker 4', 'basePrice': 14000, 'currentPrice': 14000, 'priceMult': 1.35, 'power': 50, 'type': 'auto'},
  {'name': 'Auto Clicker 5', 'basePrice': 50000, 'currentPrice': 50000, 'priceMult': 1.40, 'power': 100, 'type': 'auto'},
  {'name': 'Auto Clicker 6', 'basePrice': 150000, 'currentPrice': 150000, 'priceMult': 1.50, 'power': 1000, 'type': 'auto'},
];




class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clicker Game',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => HomeScreen(),
        '/about': (context) => About(),
        '/expanded': (context) => ExpandedContainers(),
      },
    );
  }
}


class MyButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed; // function parameter type

  MyButton({super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed, // calling the function
      child: Text(label),
    );
  }
}


void greetUser(BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Hello, welcome to my Flutter finals project\nThis was rush made it doesn't save yet, has a lot of bugs, and other stuff"),
      behavior: SnackBarBehavior.floating,
      margin: EdgeInsets.all(16),
      duration: Duration(seconds: 10),
    ),
  );
}


class About extends StatelessWidget {
  const About({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("About"),
        backgroundColor: Colors.amber,
        actions: [
          IconButton(
            icon: Icon(Icons.home),
            tooltip: "Go to Home",
            onPressed: () {
              Navigator.pushNamed(context, '/');
            },
          ),
          IconButton(onPressed: (){
            Navigator.pushNamed(context, '/expanded');
          }, icon: Icon(Icons.square), tooltip: "Expanded containers example",),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // --- IMAGE ---
            Image.asset(
              'images/cat.jpg', 
              width: 150,
              height: 150,
            ),

            SizedBox(height: 20),

            // --- TEXT ---
            Text(
              'This is a simple clicker game built with Flutter.',
              style: TextStyle(fontSize: 20),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 20),

            // --- BUTTON ---
            MyButton(label: "Hello", onPressed: () => greetUser(context)),
            Container(height: 20), // spacing


          ],
        ),
      ),
    );
  }
}


class ExpandedContainers extends StatelessWidget {
  const ExpandedContainers({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Expanded Containers Example / Flag of the Netherlands'),
        backgroundColor: Colors.purple,
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(color: Colors.orange),
          ),
          Expanded(
            child: Container(color: Colors.white),
          ),
          Expanded(
            child: Container(color: Colors.blue),
          ),
        ],
      ),
    );
  }
}

class TheOtherRequirements extends StatelessWidget {
  const TheOtherRequirements({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Other Requirements'),
        backgroundColor: Colors.brown,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),  // << PADDING EXAMPLE
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Center(
              child: Container(
                margin: const EdgeInsets.only(bottom: 20),  // << MARGIN EXAMPLE
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.indigo[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  "This is a container with padding and margin",
                  style: TextStyle(
                    fontSize: 20,
                    fontFamily: 'MyFont',
                  ),
                ),
              ),
            ),

            Center(
              child: Text(
                "Here is a network image:",
                style: TextStyle(
                  fontSize: 18,
                  fontFamily: 'MyFont',
                ),
              ),
            ),

            SizedBox(height: 15),

            Center(
              child: Image.network(
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ3NIDsWk8F99Uo5UZVWCPBJZtT-N9gkE0M0w&s',  // << IMAGE ASSET
                width: 500,
                height: 400,
                fit: BoxFit.cover,
              ),
            ),

          ],
        ),
      ),
    );
  }
}



class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}



class _HomeScreenState extends State<HomeScreen> {
  int counter = 0; //10000000; // ignore initial clicks for testing
  int countPwr = 1;
  int autoPwr = 0;
  

@override
void initState() {
  super.initState();
  startAutoClicker();
}

void startAutoClicker() {
  autoClickTimer = Timer.periodic(Duration(seconds: 1), (timer) {
    if (autoPwr > 0) {
      setState(() {
        counter += autoPwr;
      });
    }
  });
}
Map<String, dynamic>? getBestAffordableUpgrade() {
  final affordable = upgrades
      .where((u) => (u['currentPrice'] as num) <= counter)
      .toList();

  if (affordable.isEmpty) return null;

  // Return the one with the highest power
  affordable.sort((a, b) => (b['power'] as num).compareTo(a['power'] as num));
  return affordable.first;
}


@override
void dispose() {
  autoClickTimer?.cancel();
  super.dispose();
}


  // list of purchased upgrades (shared with shop)
  List<Map<String, dynamic>> boughtUpgrades = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Clicker Game'),
        backgroundColor: Colors.teal,
        actions: [
          IconButton(
            icon: Icon(Icons.question_mark),
            tooltip: "How to Play",
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text('How to Play'),
                  content: Text(
                      'Tap the button to gain clicks!\n\nBuy upgrades in the shop to increase your click power.'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text('OK'),
                    ),
                  ],
                ),

              );
            },
          ),

          IconButton(
          icon: Icon(Icons.info),
          tooltip: "About this app",
          onPressed: () {
            Navigator.pushNamed(context, '/about');
          },
        ),


          // Go to shop
          Tooltip(
            message: 'Go to Shop',
            child: IconButton(
              icon: Icon(Icons.shop),
              onPressed: () {
                Navigator.push(context,
                MaterialPageRoute(
                  builder: (context) => ShopScreen(
                    counter: counter,
                    countPwr: countPwr,
                    boughtUpgrades: boughtUpgrades,
                    onPurchase: (newCounter, newClickPwr, addedAutoPwr) {
                        setState(() {
                          counter = newCounter;
                          countPwr = newClickPwr;
                          autoPwr += addedAutoPwr;   // increase auto power
                        });
                      },
                    ),
                  ),
                );
              },
            ),
          ),

          IconButton(
            icon: Icon(Icons.upgrade),
            tooltip: "View purchased upgrades",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BoughtUpgradesScreen(
                    boughtUpgrades: boughtUpgrades,
                  ),
                ),
              );
            },
          ),
          IconButton(
              icon: Icon(Icons.pages),
              tooltip: "Padding, Margin, Font, Image Asset Example",
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => TheOtherRequirements()),
                );
              },
            ),

        ],
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Card(
            //   margin: EdgeInsets.all(16),
            //   child: Padding(
            //     padding: EdgeInsets.all(12),
            //     child: Text(
            //       "Welcome to the Clicker Game!\nTap the button below to earn clicks and buy upgrades in the shop.",
            //       style: TextStyle(fontSize: 18, fontFamily: 'Arial'),
            //       textAlign: TextAlign.center,
            //     ),
            //   ),
            // ),
            Text("Clicks:", style: TextStyle(fontSize: 28)),

            Text(
              '$counter',
              style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 30),

            Text(
              "Click Power: $countPwr",
              style: TextStyle(fontSize: 22, color: Colors.grey[700]),
            ),

            Text(
              "Auto Clickers: $autoPwr per second",
              style: TextStyle(fontSize: 22, color: Colors.grey[700]),
            ),
            SizedBox(height: 30),

            // CLICK BUTTON
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                textStyle: TextStyle(fontSize: 22),
              ),
              onPressed: () {
                setState(() {
                  counter += countPwr;
                });
              },
              child: Text("Click Me!"),
            ),
          ],
        ),
      ),

      // floatingActionButton: FloatingActionButton(
      //   tooltip: 'Open Shop',
      //   onPressed: () {
      //     Navigator.push(
      //       context,
      //       MaterialPageRoute(
      //         builder: (context) => ShopScreen(
      //           counter: counter,
      //           countPwr: countPwr,
      //           boughtUpgrades: boughtUpgrades,
      //           onPurchase: (newCounter, newClickPwr, addedAutoPwr) {
      //               setState(() {
      //                 counter = newCounter;
      //                 countPwr = newClickPwr;
      //                 autoPwr += addedAutoPwr;   // increase auto power
      //               });
      //             },
      //         ),
      //       ),
      //     );
      //   },
      //   child: Icon(Icons.upgrade),
      // ),
      bottomNavigationBar: Builder(
          builder: (BuildContext bottomContext) {
            final best = getBestAffordableUpgrade();

            return BottomAppBar(
              color: Colors.teal,
              child: Row(
                children: [
                  MyButton(
                    label: 'Hello',
                    onPressed: () {
                      greetUser(bottomContext);
                    },
                  ),
                  Container(width: 20), // spacing
                  Text("@2025 Clicker Game, Finals Flutter Project. Esto, Karl Adam J. " , style: TextStyle(color: Colors.white,) ),
                  Container(width: 20), // spacing
                  Card(
                    color: Colors.lightBlue[200],
                    margin: EdgeInsets.all(8),
                    child: Padding(
                      padding: EdgeInsets.all(8),
                      child: Text(
                        best != null
                            ? "Best Affordable: ${best['name']} (+${best['power']} Power for ${(best['currentPrice'] as num).toInt()} clicks)"
                            : "No affordable upgrades",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                   ),
                ],
              ),
            );
          },
        ),
    );
  }
}



class ShopScreen extends StatefulWidget {
  final int counter;
  final int countPwr;
  

  /// ALWAYS required; always a valid (non-null) List
  final List<Map<String, dynamic>> boughtUpgrades;

  /// Callback to update HomeScreen state
  final Function(int newCounter, int newClickPwr, int addedAutoPwr) onPurchase;


  ShopScreen({super.key, 
    required this.counter,
    required this.countPwr,
    required this.onPurchase,
    required this.boughtUpgrades,
  });

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  late int localCounter;
  late int localClickPwr;
  late int localAutoPwr;

  @override
  void initState() {
    super.initState();
    localCounter = widget.counter;
    localClickPwr = widget.countPwr;
    localAutoPwr = 0;
  }
int getOwnedCount(String name) {
  final item = widget.boughtUpgrades.firstWhere(
    (u) => u['name'] == name,
    orElse: () => {},
  );
  return item.isEmpty ? 0 : item['count'];
}



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Upgrade Shop"),
        backgroundColor: Colors.orange,
        actions: [
          IconButton(onPressed: (){
            Navigator.pop(context, 
            MaterialPageRoute(
              builder: (context) => HomeScreen(),
              
            ),
            
            );
          }, icon: Icon(Icons.home), tooltip: "Go to Home",),
          IconButton(
            icon: Icon(Icons.upgrade),
            tooltip: "View purchased upgrades",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BoughtUpgradesScreen(
                    boughtUpgrades: widget.boughtUpgrades,
                  ),
                ),
              );
            },
          ),
        ],
      ),

      body: ListView.builder(
        itemCount: upgrades.length,
        itemBuilder: (context, index) {
          final upgrade = upgrades[index];

          // SAFELY cast values to int
          final int price = (upgrade['currentPrice'] as num).toInt();
          final int power = (upgrade['power'] as num).toInt();

          return Card(
            margin: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            child: ListTile(
              leading: Icon(
              upgrade['type'] == 'click' ? Icons.touch_app : Icons.autorenew,
              color: upgrade['type'] == 'click' ? Colors.blue : Colors.green,
              size: 32,
            ),

              title: Text(upgrade['name']),
              subtitle: Text(
              "Cost: $price • +$power Power\nOwned: ${getOwnedCount(upgrade['name'])}",
            ),

              
              trailing: ElevatedButton(
                child: Text("Buy"),
                onPressed: () {
                  if (localCounter >= price && localCounter - price >= 0) {

                    // Deduct cost
                    localCounter -= price;

                    // Apply power
                    if (upgrade['type'] == 'click') {
                      localClickPwr += power;
                    } else if (upgrade['type'] == 'auto') {
                      localAutoPwr += power;
                    }

                    // Track purchase count
                    final existingIndex = widget.boughtUpgrades.indexWhere(
                      (u) => u['name'] == upgrade['name'],
                    );

                    if (existingIndex == -1) {
                      widget.boughtUpgrades.add({
                        'name': upgrade['name'],
                        'power': power,
                        'count': 1,
                      });
                    } else {
                      widget.boughtUpgrades[existingIndex]['count']++;
                    }

                    int addedAuto = (upgrade['type'] == 'auto') ? power : 0;

                    widget.onPurchase(localCounter, localClickPwr, addedAuto);


                    // Increase price
                    setState(() {
                      final double mult = upgrade['priceMult'];
                      upgrade['currentPrice'] = (price * mult).round();
                    });

                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("Not enough clicks!"),
                        duration: Duration(milliseconds: 500),
                      ),
                    );
                  }
                },
              ),
            ),
          );
        },
      ),
    bottomNavigationBar: BottomAppBar(
        color: Colors.orange,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            "You have $localCounter clicks | Click Power: $localClickPwr | Auto Power: $localAutoPwr/sec",
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 24),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}



class BoughtUpgradesScreen extends StatelessWidget {
  final List<Map<String, dynamic>> boughtUpgrades;

  BoughtUpgradesScreen({super.key, required this.boughtUpgrades});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Purchased Upgrades"),
        backgroundColor: Colors.green,
      ),
      body: boughtUpgrades.isEmpty
          ? Center(
              child: Text(
                "No upgrades bought yet!",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            )
          : ListView.builder(
              itemCount: boughtUpgrades.length,
              itemBuilder: (context, index) {
                final up = boughtUpgrades[index];
                return Card(
                  margin: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                  child: ListTile(
                    leading: Icon(Icons.check_circle, color: Colors.green),
                    title: Text(up['name']),
                    subtitle: Text(
                      "Power: +${up['power']} each\nBought: ${up['count']} times",
                    ),
                  ),
                );
              },
            ),
    );
  }
}
