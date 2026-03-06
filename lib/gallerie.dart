import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MesPhotos extends StatelessWidget{

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text('Ma Gallerie'),
        backgroundColor: Colors.pinkAccent,

      ),


        body: Center(
            child: Column(
                mainAxisAlignment : MainAxisAlignment.center,
                children : <Widget>[
                Text("Ecran de la Gallerie",style: TextStyle(
              fontSize: 40,
              color: Colors.deepOrangeAccent,
              fontWeight: FontWeight.bold,
            ),
            ),
                ]

        )
    )
    );


  }

}