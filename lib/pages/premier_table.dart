import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latihan2/controllers/premier_table_controller.dart';

class PremierTablePage extends StatelessWidget {
  PremierTablePage({super.key});

  final controller = Get.find<PremierTableController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Premiere League"),
      ),
      body: Container(
        margin: EdgeInsets.all(10), 
        child: Obx((){

          if(controller.isLoading.value){
            return Center(child: CircularProgressIndicator(),);
          }
          return RefreshIndicator(  
            onRefresh: () {
           return controller.fetchPremierTable();
            },
            child: ListView.builder(
            itemCount: controller.standings.length,  
            itemBuilder: (context, index) {
              final team = controller.standings[index];
              return Card(child: ListTile(
                leading: CircleAvatar(backgroundImage: NetworkImage(team.strBadge),),
                trailing: Text(team.intPoints),
                subtitle: Text("Played: " +team.intPlayed + " W: " +team.intWin + " D: "+team.intDraw + " L: "+team.intLoss),
              title: Text(team.strTeam.toString()),
             ));
            }),
          );
        }),
      ),
    );
  }
}