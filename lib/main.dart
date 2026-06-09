import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Connections Imitation Game',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      debugShowCheckedModeBanner: false,
      home: const LandingPage(title: 'Flutter Demo Home Page'),
    );
  }
}

class LandingPage extends StatefulWidget {
  const LandingPage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {

  List<Word> words = [];

  List<Category> categories = [];

  String gameState = '';

  int attempts = 4;


  @override
  void initState() {
    super.initState();

    words = [
      Word('Skink', 'Kinds Of Lizards'),
      Word('Basilisk', 'Kinds Of Lizards'),
      Word('Dragon', 'Kinds Of Lizards'),
      Word('Monitor', 'Kinds Of Lizards'),
      
      Word('Display', 'Indicate, As Emotions'),
      Word('Express', 'Indicate, As Emotions'),
      Word('Betray', 'Indicate, As Emotions'),
      Word('Register', 'Indicate, As Emotions'),
      
      Word('Drafting', '___ Table'),
      Word('Dinner', '___ Table'),
      Word('Times', '___ Table'),
      Word('Round', '___ Table'),

      Word('Post', 'Pillar'),
      Word('Shaft', 'Pillar'),
      Word('Stake', 'Pillar'),
      Word('Pole', 'Pillar'),
    ];
    words.shuffle();

  }

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        padding: EdgeInsets.all(10.0),
        children: [
          Center(
            child: Text('Create four groups of four! Words selected: ${words.where((word) => word.selected).toList().length}')
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(0.0, 16.0, 0.0, 16.0),
            child: Center(
              child: Container(
                width: 475.0,
                  child: attempts > 0 ? Wrap(
                    spacing: 25.0,
                    runSpacing: 25.0,
                    children: [ 
                      ...categories.map((category) {
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(10.0),
                          child: Container( 
                            width: 475.0,
                            height: 100.0,
                            color: Colors.brown[200],
                            child: Column(
                              children: [
                                Center(
                                  child: Text(
                                    category.category,
                                    style: TextStyle(color: Colors.black, fontSize: 24.0),
                                  ),
                                ),
                                Center(
                                  child: Text(
                                    category.words(),
                                    style: TextStyle(color: Colors.black, fontSize: 20.0),
                                  ),
                                ),
                              ]
                            )
                          )
                        );
                      }),
                      ...words.where((word) => !categories.map((category) => category.category).contains(word.category)).map((word) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            if (words.where((word) => word.selected).toList().length < 4) {
                              word.selected = !word.selected;
                            } else if (word.selected) {
                              word.selected = false;
                            }
                            
                          });
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10.0),
                          child: Container( 
                            width: 100.0,
                            height: 100.0,
                            color: word.selected ? Colors.blueGrey[800] : Colors.brown[50],
                            child: Center(
                              child: Text(
                                word.label,
                                style: TextStyle(color: word.selected ? Colors.white : Colors.black),
                              ),
                            )
                          )
                        )
                      );
                    })],
                    // (BuildContext context, int index) {
                    //   return Container (
                    //     child: Center(
                    //       child: ElevatedButton(
                    //           child: Text(index.toString(), style: TextStyle(color: Colors.white, fontSize: 40),),
                    //       ))
                    //       )
                    //     );
                    // }
                  ) : 
                  SizedBox(height: 475.0, width: 475.0, child: Center(child: Text(categories.length > 3 ? 'You Won!': 'You Lost', style: TextStyle(fontSize: 24.0))))
                ) 
            )
          ),
          
          Padding(
            padding: EdgeInsets.fromLTRB(0.0, 0.0, 0.0, 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Mistakes Remaining'),
                const SizedBox(width: 10),

                ...List.generate(attempts, (index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: CircleAvatar(
                      radius: 8,
                      backgroundColor:
                          (attempts - index) > 0
                              ? Colors.blueGrey.shade400
                              : Colors.blueGrey.shade50,
                    ),
                  );
                }),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 16.0,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  side: BorderSide(color: Colors.black, 
                  width: 1.0)
                ),
                child: Text('Shuffle'),
                onPressed: () {
                  setState(() {
                    words.shuffle();
                  });
                }
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  side: BorderSide(
                    // color: (words.where((word) => word.selected).toList().length > 0) ? Colors.black : Colors.grey[200], 
                    color: (words.where((word) => word.selected).toList().isNotEmpty) ? Colors.black : Colors.grey, 
                    width: 1.0
                    )
                ),
                child:Text('Deselect All',
                  style: TextStyle(color: (words.where((word) => word.selected).toList().isNotEmpty) ?  Colors.black : Colors.grey)
                ),
                onPressed: () {
                  setState(() {
                    deselectWords(words);
                  });
                }
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  side: BorderSide(
                    color: (words.where((word) => word.selected).toList().length == 4) ? Colors.black : Colors.grey,  
                    width: 1.0)
                ),
                child: Text('Submit',
                  style: TextStyle(color: (words.where((word) => word.selected).toList().length == 4) ?  Colors.black : Colors.grey)
                ),
                onPressed: () {

                  setState(() {
                    if (attempts > 0) {
                      List<Word> selectedWords = words.where( (word) => word.selected ).toList();
                      String category = selectedWords.first.category;

                      bool match = selectedWords.every((word) => word.category == category);
                      
                      if (match) {
                        categories.add(Category(category, selectedWords.toList()));
                        if (categories.length > 3) {
                          attempts = 0;
                        }
                      } else {
                        
                        attempts -= 1;
                      }

                      deselectWords(words);

                    }
                    

                  });
                }
              ),
            ],
          )
        ]
      )

    );
  }
  
}


class Word {
  String label;
  String category;
  bool solved = false;
  bool selected = false;
  Word(this.label, this.category);
}

class Category {
  String category;
  List<Word> wordNames;
  String words() {
    return wordNames.map((word) => word.label).join(', ');
  }
  Category(this.category, this.wordNames);
}

void deselectWords(List<Word> words) {
  for (var word in words) {
    word.selected = false;
  }
  
}
