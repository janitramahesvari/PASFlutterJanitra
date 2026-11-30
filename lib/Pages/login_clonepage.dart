import 'package:janitrapas_14/Component/loginclonebutton.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:janitrapas_14/Controller/Login_controller.dart';

class LoginClonePage extends StatelessWidget {

LoginClonePage ({super.key});

 final LoginController controller = Get.put(LoginController());
  @override
  Widget build(BuildContext context) {
    
 //TextEditingController txtEmailorPhone = TextEditingController();

     return Scaffold(
      appBar: AppBar( title: Text("Login Clone Page")),
      body: SingleChildScrollView(
        child: Column(children: [
            
        SizedBox(height: 25),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
         child: Column(
          children:[
            TextField(
             controller: controller.txtUsername,
             decoration: InputDecoration(label: Text("input username")),
            ),
            TextField(
             controller: controller.txtPassword,
             obscureText: true,
             decoration: InputDecoration(label: Text("input password")),
            ),
          ]
         )
        
        // Loginclonetxtfield(txtController: txtEmailorPhone, myHint: "Email atau Nomor Telepon")
        
        ),
        
        
          const SizedBox(height: 25),
        Obx(
          ()=>controller.isLoading.value
          ?Center(child: CircularProgressIndicator())
         :LoginCloneButton(text: "Login", onPressed: (){controller.login();
         })
         )
         // ElevatedButton(onPressed:(){}, child: Text("Berikutnya"), style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, foregroundColor: Colors.white)),
        
        ],),
      )
      );
  }
}