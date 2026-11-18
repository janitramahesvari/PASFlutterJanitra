import 'package:get/get.dart';
import'package:janitrapas_14/controller/detailteam_controller.dart';
import 'package:janitrapas_14/Models/team_model.dart';

class DetailTeamPage extends StatelessWidget {
  const DetailTeamPage ({super.key});

  @override
  Widget build(BuildContext context) {
    // Tangkap object MakananModels dari halaman list
    // final LoginModel makanan = Get.arguments;

    final controller = Get.put(DetailteamController());
final Team = controller.Team;

    return Scaffold(
      appBar: AppBar(
        title: Text(makanan.title),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Gambar Utama Makanan
            Image.network(
              Team.image,
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
            ),
            
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 2. Nama Makanan
                  Text(
                    .title,
                    style: const TextStyle(
                      fontSize: 24, 
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),

                  // 3. Harga Makanan
                  Text(
                    .strStadium,
                    style: const TextStyle(
                      fontSize: 20, 
                      color: Colors.green, 
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
 
 //ini kalo ga reusable
//                   Text("Harga: Rp${controller.harga}"),
// Text("Diskon: Rp${controller.diskon}"),
// Text("Subtotal: Rp${controller.subtotal}"),
// Text("Pajak: Rp${controller.pajak}"),
// Text("Kupon: Rp${controller.kupon}"),
// Text("Total Pembayaran: Rp${controller.total}"),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}