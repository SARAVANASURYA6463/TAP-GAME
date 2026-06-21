import 'package:flutter/material.dart';


void main() {
  runApp(MaterialApp(
      debugShowCheckedModeBanner: false,
      home  : Gamepage()));
}
class Gamepage extends StatelessWidget{
  const Gamepage({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: Column(
        children: [
          Container(
            color: Colors.red,
            height: MediaQuery.of(c.3+ntext).size.height/2,
            width: double.infinity,
            child: Center(
              child: MaterialButton(onPressed:(){
                Navigator.push(context,MaterialPageRoute(builder: (context) => Playpage()));
              },
                color: Colors.white,
                shape: CircleBorder(),
                height: 100,
                child: Text("Start"),


              ),
            ),
          ),
          Container(
            color: Colors.blue,
            height:MediaQuery.of(context).size.height/2,
            width: double.infinity,
            child: Center(
              child: MaterialButton(onPressed:(){
                Navigator.push(context,MaterialPageRoute(builder: (context) => Playpage()));
              },
                color: Colors.white,
                shape: CircleBorder(),
                height: 100,
                child: Text("Start"),


              ),
            ),
          )
        ],
      ),

    );
  }
}
class Playpage extends StatefulWidget{

  @override
  State<Playpage> createState() => _PlaypageState();


}

class _PlaypageState extends State<Playpage> {
  double rhight = 0;
  double bhight=0;
  bool ini=false;
  int as=0;
  int bs=0;
  Widget build(BuildContext context){

    if(ini==false){
      rhight= MediaQuery.of(context).size.height/2;
      bhight= MediaQuery.of(context).size.height/2;
      ini = true;
    }

    return
      Scaffold(
        body: Column(
          children: [
            MaterialButton(onPressed: (){
              setState(() {      
                rhight=rhight+30;
                bhight= bhight-30;
                as = as+5;
              });
              double max = MediaQuery.of(context).size.height-60;
              if(rhight>max){

                  Navigator.push(context,MaterialPageRoute(builder: (context) => Winningpage(as, "A")));
              }
              
            },
              padding: EdgeInsets.zero,
              child: Container(
                  color: Colors.red,
                  height: rhight,
                  width: double.infinity,
                  alignment: Alignment.topRight,
                  padding: EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Expanded(child: Text("Player A", style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),)),
                      Text(as.toString(),style: TextStyle(fontSize: 20),)
                    ],
                  )
              ),
            ),
            MaterialButton(onPressed: (){
              setState(() {
                bhight=bhight+30;
                rhight=rhight-30;
                bs=bs+5;
              });
              double max = MediaQuery.of(context).size.height-60;
              if(bhight>max){
                Navigator.push(context,MaterialPageRoute(builder: (context) => Winningpage(bs, "B")));
              }
            },
              padding: EdgeInsets.zero,
              child: Container(
                  color: Colors.blue,
                  height: bhight,
                  width: double.infinity,
                  alignment: Alignment.bottomLeft,
                  padding: EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Expanded(child: Text("Player B", style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),)),
                      Text(bs.toString(),style: TextStyle(fontSize: 20),)
                    ],
                  )



              ),
            ),
          ],
        ),
      );
  }
}
// ignore: must_be_immutable
class Winningpage extends StatelessWidget{
  int score=0;
  String player= "";
  Winningpage(this.score,this.player);
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: player== "A" ? Colors.red : Colors.blue,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(score.toString(),style: TextStyle(fontSize:26,fontWeight: FontWeight.bold), ),
            Text(player == "A" ? "Player A Won" : "Player B Won",style: TextStyle(fontSize: 24),),
            MaterialButton(onPressed: (){
              Navigator.pop(context);
              Navigator.pop(context);
            },
              child: Text("Restart Game"),
              color: Colors.white,

            )

          ],
        ),
      ),

    );

  }
}
