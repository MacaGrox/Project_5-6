import 'package:english_words/english_words.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MyAppState(),
      child: MaterialApp(
        title: 'The test app',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
        ),
        home: MyHomePage(),
      ),
    );
  }
}

class MyAppState extends ChangeNotifier {
  var current = WordPair.random();
  Color color = Colors.red;
  var favorites = <WordPair>[];

  void getNext() {
    current = WordPair.random();
    color = getRandomColor();
    notifyListeners();
  }

  void printFavorite() {
    print(favorites);
  }

  void clearFavorite() {
    favorites = <WordPair>[];
    print("Clear favorite list");
  }

  void toggleFavorite() {
    if (favorites.contains(current)) {
      favorites.remove(current);
      print("Word DissLikes");
    } else {
      print("Add word to like list");
      favorites.add(current);
    }
    notifyListeners();
  }

  Color getRandomColor() {
    final colors = [
      Colors.red,
      Colors.blue,
      Colors.yellow,
      Colors.green,
      Colors.black,
      Colors.purple,
      Colors.grey,
      Colors.white,
      Colors.orange,
      Colors.brown,
      Colors.pink,
      Colors.deepOrange,
      Colors.lightBlue,
    ];
    colors.shuffle();
    return colors.first;
  }
}

/*
class MyHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var appState = context.watch<MyAppState>();
    var pair = appState.current;
    var color = appState.color;

    IconData icon;
    if (appState.favorites.contains(pair)) {
      icon = Icons.favorite;
    } else {
      icon = Icons.favorite_border;
    }

    return Scaffold(
      body: Center(
        child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
            //Text('\nProject 5/6 yeayyy '),
            BigCard(pair: pair, color: color),

            SizedBox(height: 50,),

            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    appState.toggleFavorite();
                  },
                  icon: Icon(icon),
                  label: Text('Like'),
                ),

                SizedBox(width: 20,),

                ElevatedButton(onPressed: () {appState.clearFavorite();}
                    ,child: Text("Clear favorite")),

                SizedBox(width: 20,),

                ElevatedButton(onPressed: () {print("button presse and get the next words!!"); appState.getNext();}
                    ,child: Text("Next random words")),

                SizedBox(width: 20,),

                ElevatedButton(onPressed: () {appState.printFavorite();}
                    ,child: Text("Print favorate word to console")),

              ],
            )

          ]
        ),
      )
    );
  }
}
 */

// ...

class MyHomePage extends StatefulWidget {
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

var selectedIndex = 0;

class _MyHomePageState extends State<MyHomePage> {
  bool RailExtended = false;

  @override
  Widget build(BuildContext context) {
    // ...

    Widget page;
    switch (selectedIndex) {
      case 0:
        page = GeneratorPage();
        break;
      case 1:
        page = Favorites();
        break;
      case 2:
        page = LoginPage();
        break;
      default:
        throw UnimplementedError('no widget fo $selectedIndex');
    }

// ...
    return LayoutBuilder(builder: (context, constraints) {
      return Scaffold(
        body: Row(
          children: [
            SafeArea(
              child: Column(
                children: [
                  IconButton(
                    icon: Icon(Icons.menu),
                    onPressed: () {
                      setState(() {
                        RailExtended = !RailExtended;
                      });
                    },
                  ),
                  Expanded(
                    child: NavigationRail(
                      extended: RailExtended,
                      destinations: [
                        NavigationRailDestination(
                          icon: Icon(Icons.home),
                          label: Text('Home'),
                        ),
                        NavigationRailDestination(
                          icon: Icon(Icons.favorite),
                          label: Text('Favorites'),
                        ),
                        NavigationRailDestination(
                          icon: Icon(Icons.login),
                          label: Text('Project 5/6 yayayaay'),
                        ),
                      ],
                      selectedIndex: selectedIndex,
                      onDestinationSelected: (value) {
                        setState(() {
                          selectedIndex = value;
                          RailExtended = false;
                        });
                        print("page $value has been selected");
                      },
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                color: Theme.of(context).colorScheme.primaryContainer,
                child: page,
              ),
            ),
          ],
        ),
      );
    });
  }
}

class GeneratorPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var appState = context.watch<MyAppState>();
    var pair = appState.current;
    var color = appState.color;

    IconData icon;
    if (appState.favorites.contains(pair)) {
      icon = Icons.favorite;
    } else {
      icon = Icons.favorite_border;
    }

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          BigCard(
            pair: pair,
            color: color,
          ),
          SizedBox(height: 11),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton.icon(
                onPressed: () {
                  appState.toggleFavorite();
                },
                icon: Icon(icon),
                label: Text('Like'),
              ),
              SizedBox(width: 20),
              ElevatedButton(
                onPressed: () {
                  appState.getNext();
                },
                child: Text('Next'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ...
class Favorites extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var appState = context.watch<MyAppState>();
    final theme = Theme.of(context);

    if (appState.favorites.isEmpty) {
      return Center(
        child: Text("No favorites yet."),
      );
    }

    return ListView.builder(
      itemCount: appState.favorites.length,
      itemBuilder: (context, index) {
        var pair = appState.favorites[index];

        ElevatedButton(
          onPressed: () {
            appState.clearFavorite();
          },
          child: Text('Like'),
        );

        return ListTile(
          title: Text(
            pair.asPascalCase,
            style: theme.textTheme.titleLarge,
          ),
        );
      },
    );
  }
}

class BigCard extends StatelessWidget {
  const BigCard({
    super.key,
    required this.pair,
    required this.color,
  });

  final WordPair pair;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final style = theme.textTheme.displayLarge!.copyWith(
      color: theme.colorScheme.onPrimary,
    );

    return SizedBox(
      width: 361,
      height: 200,
      child: Card(
        color: color,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: Text(
              pair.asSnakeCase,
              style: style,
              semanticsLabel: "${pair.first} ${pair.second}",
            ),
          ),
        ),
      ),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _visible = false;

  void _showMessage(String msg) {
    setState(() {
      _message = msg;
      _visible = true;
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _visible = false;
        });
      }
    });
  }

  bool _isLoading = false;
  String _message = '';

  Future<void> _login() async {
    setState(() {
      _isLoading = true;
      _message = '';
    });

    final url = Uri.parse('http://145.24.237.225:8091/api/auth/login');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'emailAddress': _usernameController.text.trim(),
        'password': _passwordController.text.trim(),
      }),
    );

    setState(() => _isLoading = false);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final accessToken = data['accessToken'];
      final refreshToken = data['refreshToken'];

      // 保存 Token
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('accessToken', accessToken);
      await prefs.setString('refreshToken', refreshToken);

      print("Login succesful, and the access token is: " + accessToken);
      print("Login succesful, and the refresh token is: " + refreshToken);

      setState(() {
        _showMessage("Login successful!!");
        print(
            "Login successful, gather refresh/access token and stored in local");
      });
    } else {
      setState(() {
        _showMessage("Login failed");
        print(
            "Login failed, please be aware with response msg:  ${response.body}");
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.colorScheme.primaryContainer,
        foregroundColor: theme.colorScheme.onPrimaryContainer,
        title: const Text('Connectr to Dino-Care'),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: theme.colorScheme.primaryContainer,
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.book,
                size: 80, color: theme.colorScheme.onPrimaryContainer),
            const SizedBox(height: 20),
            TextField(
              controller: _usernameController,
              decoration: InputDecoration(
                labelText: 'Email',
                labelStyle:
                    TextStyle(color: theme.colorScheme.onPrimaryContainer),
                enabledBorder: UnderlineInputBorder(
                  borderSide:
                      BorderSide(color: theme.colorScheme.onPrimaryContainer),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide:
                      BorderSide(color: theme.colorScheme.onPrimaryContainer),
                ),
              ),
              style: TextStyle(color: theme.colorScheme.onPrimaryContainer),
            ),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Password',
                labelStyle:
                    TextStyle(color: theme.colorScheme.onPrimaryContainer),
                enabledBorder: UnderlineInputBorder(
                  borderSide:
                      BorderSide(color: theme.colorScheme.onPrimaryContainer),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide:
                      BorderSide(color: theme.colorScheme.onPrimaryContainer),
                ),
              ),
              style: TextStyle(color: theme.colorScheme.onPrimaryContainer),
            ),
            const SizedBox(height: 50),
            ElevatedButton(
              onPressed: _isLoading ? null : _login,
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.colorScheme.primary,
                foregroundColor: theme.colorScheme.onPrimary,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: _isLoading
                  ? CircularProgressIndicator(
                      color: theme.colorScheme.onPrimary)
                  : const Text('Login'),
            ),
            const SizedBox(height: 20),
            AnimatedOpacity(
              opacity: _visible ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 800),
              child: Text(
                _message,
                style: TextStyle(
                  fontSize: 16,
                  color: _message.contains("successful")
                      ? theme.colorScheme.secondary
                      : Colors.redAccent,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
