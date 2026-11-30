
import 'package:get/get.dart';
import 'package:janitrapas_14/Models/makanan_model.dart';

class TransaksiController extends GetxController {
  late MakananModels makanan;

  int jumlah = 1;

  var subtotal = 0.obs;
  var ppn = 0.0.obs;
  var totalBayar = 0.0.obs;

  @override
  void onInit() {
    super.onInit();

    final arguments = Get.arguments;
    makanan = arguments;
  }

  void hitungPembayaran() {
    int harga = int.parse(makanan.hargaMakanan);

    int hasilSubtotal = harga * jumlah;
    double hasilPpn = hasilSubtotal * 0.05;
    double hasilTotal = hasilSubtotal + hasilPpn;

    subtotal.value = hasilSubtotal;
    ppn.value = hasilPpn;
    totalBayar.value = hasilTotal;
  }
}
