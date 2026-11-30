
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:janitrapas_14/Models/team_model.dart';

// controller

class ListTeamController extends GetxController {

  var listTeam = <Team>[].obs;
  var isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  void loadData() async {
    try {
      isLoading.value = true;

      // Menentukan alamat API
      final url = Uri.parse(
        "https://www.thesportsdb.com/api/v1/json/123/search_all_teams.php?l=English%20Premier%20League"
      );

      // Mengambil data dari API
      final response = await http.get(url);

      // Memeriksa apakah request berhasil
      if (response.statusCode == 200) {

        // Mengambil JSON dari model
        final hasil = premierLeagueModelFromJson(response.body);

        listTeam.value = hasil.teams;

      } else {
        Get.snackbar("Gagal", "Gagal mengambil data klub");
      }

    } catch (e) {
       Get.snackbar("Gagal", "Tidak dapat mengambil data klub");
      print("errornya " + e.toString());

    } finally {
      isLoading.value = false;
    }
  }
}
