import 'package:get/get.dart';
import 'package:janitrapas_14/Models/makanan_model.dart';

class HomeController extends GetxController{
 List<MakananModels> listMakanan = [
    MakananModels(namaMakanan: "Nasi Goreng Spesial", hargaMakanan: "Rp25.000",
     gambarMakanan:"https://www.dapurkobe.co.id/wp-content/uploads/soto-ayam.jpg"),

    MakananModels(namaMakanan: "Ayam Bakar Madu", hargaMakanan: "u Rp30.000", 
    gambarMakanan: "https://tourism.kuduskab.go.id/wp-content/uploads/2024/12/lentog-tanjung-4-1536x1024.jpg"),

    MakananModels(namaMakanan: "Sate Ayam Madura", hargaMakanan: "Rp28.000", 
    gambarMakanan: "https://disbudpar.kuduskab.go.id/kurmacenter/wp-content/uploads/2022/12/3-2-768x768.jpg"),


    MakananModels(namaMakanan: "Mie Ayam Bakso", hargaMakanan: "Rp20.000",
     gambarMakanan:"https://nico.co.id/wp-content/uploads/2025/12/garang-asem.jpg"),


    MakananModels(namaMakanan: "Es Teh Manis Jumbo", hargaMakanan: "Rp8.000",
    gambarMakanan:"https://cdn-linkumkm.bri.co.id/uploads/library/1/2/4/0/2/12402.jpg"),
  ].obs;


}