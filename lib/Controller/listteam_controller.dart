import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:janitrapas_14/Models/team_model.dart';


//controller


class ListTeamController extends GetxController{

  // var → membuat variabel.

// listMakanan → nama variabel yang kamu tentukan sendiri.

// <LoginModel> → tipe objek yang akan ditampung berdasarkan Model.

// [ ] → list masih kosong.

// .obs → menjadikan list reaktif menggunakan GetX.
//ini yg dr models 
  var listTeam = <Team>[].obs;

  @override
void onInit() {
  super.onInit();
  loadData();
}

  void loadData() async{
    try {
      //Menentukan alamat API yang akan diminta oleh aplikasi.
      final url= Uri.parse(" https://www.thesportsdb.com/api/v1/json/123/search_all_teams.php? l=English%20Premier%20League");

      //mengambil data dr api
      final response = await http.get(url);

      //Memeriksa apakah permintaan berhasil.

//Kode 200 berarti request berhasil diproses oleh server.
      

      if(response.statusCode == 200){
        // dr model parser
        listTeam.value = premierLeagueModelFromJson(response.body);

      }else{
           Get.snackbar("Gagal", "Gagal mengambil data resep");
      }
     } catch(e){
        print("errornya"+e.toString());
      }
    }
  }

  

  
