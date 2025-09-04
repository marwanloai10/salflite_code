import 'package:flutter/material.dart';
import 'sqldp.dart';
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  sqldb sqlDb =sqldb();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     body: Container(
       padding: EdgeInsets.only(left: 130.0),
       child: Column(
         mainAxisAlignment: MainAxisAlignment.center,
         crossAxisAlignment: CrossAxisAlignment.center,
         children: [
           Container(
             color: Colors.red,
             child: MaterialButton(onPressed: ()async{
               int response = await sqlDb.insertdata("INSERT INTO notes(note)VALUES('note one')");
               print(response);
             },
             child: Text("insert data",style: TextStyle(color: Colors.white),),),
           ),
         SizedBox(height: 20.0,)
         ,Container(
             color: Colors.red,
             child: MaterialButton(onPressed: () async {
               List<Map> response = await sqlDb.selectdata("SELECT* FROM notes");
               print(response);
             },
             child: Text("select or read data",style: TextStyle(color: Colors.white),),),
           ), SizedBox(height: 20.0,)
           ,Container(
             color: Colors.red,
             child: MaterialButton(onPressed: () async {
               int response = await sqlDb.updatedata("UPDATE notes SET note = 'note six' WHERE id = 8 ");

               print(response);
             },
             child: Text("update data",style: TextStyle(color: Colors.white),),),
           ),
         SizedBox(height: 20.0,)
         ,Container(
             color: Colors.red,
             child: MaterialButton(onPressed: ()async {
               int response = await sqlDb.deletedata("DELETE FROM notes WHERE id = 8");
               print(response);
             },
             child: Text("delete data",style: TextStyle(color: Colors.white),),),
           ),


         ],
       ),
     ),

   );
  }
}
