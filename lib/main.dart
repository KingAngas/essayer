import 'package:flutter/material.dart';
import 'gallerie.dart';
void main() {
  runApp(const MyApp());

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});



  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  bool aimer= true;
  Icon iconCoeur = Icon(Icons.favorite,color: Colors.white,);
  Icon iconCoeur1 = Icon(Icons.add,color: Colors.white,);
  Icon iconCoeur2 = Icon(Icons.accessibility,color: Colors.white,);
  String afiche = '0: acces';
  int indexselect = 0;

  final SnackBar _snackBar= SnackBar(
      content:Text("PUBLICITE"),
    duration: Duration(seconds: 4),
    backgroundColor: Colors.green,
    action: SnackBarAction(label: 'Cliquer ici', onPressed: (){}),

  );



  void indexclick(int index){
    setState(() {
      indexselect=index;
      switch(indexselect){
        case 0:  afiche='$indexselect: acces';
        break;
        case 1:  afiche='$indexselect: home';
        break;
        case 2:  Navigator.push(
            context,
            MaterialPageRoute(
                builder: (BuildContext context )=>MesPhotos())
        );
        break;

      }
    });
  }


  void ChangerCouleur() {
    setState(() {
      if (aimer){
        iconCoeur = Icon(Icons.favorite,color: Colors.red,);
        iconCoeur1 = Icon(Icons.add,color: Colors.red,);
        iconCoeur2 = Icon(Icons.accessibility,color: Colors.red,);
        aimer= false;
      }else{
        iconCoeur = Icon(Icons.favorite,color: Colors.white,);
        iconCoeur1 = Icon(Icons.add,color: Colors.white,);
        iconCoeur2 = Icon(Icons.accessibility,color: Colors.white,);
        aimer= true;
      }

    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      //appbar
      appBar: AppBar(
        title: Text('titre'),
        backgroundColor: Colors.blue,
        actions:<Widget> [
          IconButton(onPressed: ChangerCouleur, icon: iconCoeur),
          IconButton(onPressed: ChangerCouleur, icon: iconCoeur1),
          IconButton(onPressed: ChangerCouleur, icon: iconCoeur2),
        ],
      ),

      //header
      body: Center(
        child: Column(
          mainAxisAlignment : MainAxisAlignment.center,
          children : <Widget>[
            Text(
              '${afiche}',
              style : TextStyle(color : Colors.red, fontSize : 40),
            ),
            TextButton(
                onPressed: (){ScaffoldMessenger.of(context).showSnackBar(_snackBar);},
                child: Text("TextButton"),
                style: ButtonStyle(backgroundColor: WidgetStatePropertyAll<Color>(Colors.green))
            ),
            //espacement
          Padding(padding :EdgeInsets.all(10)),

            ElevatedButton(onPressed: null,
                child: Text("ElevatedButton"),
                style: ButtonStyle(backgroundColor: WidgetStatePropertyAll<Color>(Colors.yellow))
            ),
          //espacement
          Padding(padding :EdgeInsets.all(10)),

            OutlinedButton(onPressed: null,
              child: Text("OutlinedButton"),
              style: ButtonStyle(backgroundColor: WidgetStatePropertyAll<Color>(Colors.green))
            ),
            Image.asset("Assets/images/photo1.jpg",width : 150 )
            
          ],
        ),
      ),


      //footer

      bottomNavigationBar:BottomNavigationBar(
        backgroundColor: Colors.blue,
        items: <BottomNavigationBarItem> [
          //boutton home
          BottomNavigationBarItem(
              icon: Icon(Icons.accessibility),
              label: 'acces',
              tooltip: "la page acces"
          ),
          //boutton acces
          BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'home',
              tooltip: "la page d'accueil"

          ),
          //boutton acces
          BottomNavigationBarItem(
              icon: Icon(Icons.photo),
              label: 'Gallerie',
              tooltip: "Afficher Gallerie"

          ),

        ],
        onTap: indexclick,
        currentIndex: indexselect,

      ) ,
   drawer: Drawer(
     child:Column(
       children: <Widget>[
         DrawerHeader(
           child:
           Text("TitreDrawer", style: TextStyle(color:Colors.red,fontSize: 25,fontWeight:FontWeight.bold ))),
           Text("lien1",style: TextStyle(color: Colors.blue,fontSize: 25),),
           Text("lien2",style: TextStyle(color: Colors.blue,fontSize: 25),),
           Text("lien3",style: TextStyle(color: Colors.blue,fontSize: 25),),
           TextButton(
               onPressed: null,
               child: Text("TextButton")
           ),
       ]
     )

  ,),

    );


  }
}
