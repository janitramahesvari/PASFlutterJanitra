import 'package:get/get.dart';
import 'package:janitrapas_14/Models/makanan_model.dart';


class HomeController extends GetxController{

  var listMakanan = <MakananModels>[].obs;

  @override
  void onInit() {
    super.onInit();

    listMakanan.value = [
      MakananModels(
        namaMakanan: "Nasi Goreng Spesial",
        hargaMakanan: "25000",
        gambarMakanan: "https://dcostseafood.id/wp-content/uploads/2023/04/Nasi-Goreng-Spesial.jpg",
      ),
      MakananModels(
        namaMakanan: "Ayam Bakar Madu",
        hargaMakanan: "30000",
        gambarMakanan: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSgLS-Q-KB074NDw7xo7LnVVqgAhBpa2mgi6mUAnMCFdKUZ6whhVOTo01s&s=10",
      ),
      MakananModels(
        namaMakanan: "Sate Ayam Madura",
        hargaMakanan: "28000",
        gambarMakanan: "https://www.rumahmesin.com/wp-content/uploads/2017/03/resep-sate-ayam-madura-mencicipi-makanan-asli-indonesia-yang-mendunia.jpg",
      ),
      MakananModels(
        namaMakanan: "Mie Ayam Bakso",
        hargaMakanan: "20000",
        gambarMakanan: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqpbCHFPFb6i6yMME7JLbsfQ5kMumwo08xptGwkEX_e-MKIgsX12ex-xM&s=10",
      ),
      MakananModels(
        namaMakanan: "Es Teh Manis Jumbo",
        hargaMakanan: "8000",
        gambarMakanan: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS3g9PhYb-qMu177UXnMHo6sqv4501OSqngKoD0AyuLZc3UB6UrLP1LATE&s=10",
      ),
    ];
  }
}
