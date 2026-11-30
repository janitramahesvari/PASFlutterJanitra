
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:janitrapas_14/Controller/transaksi_controller.dart';

class TransaksiPage extends StatelessWidget {
  TransaksiPage({super.key});

  final controller = Get.put(TransaksiController());
  TextEditingController txtJumlah = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Transaksi Pembelian"),
      ),
      body: SingleChildScrollView(
        child: Container(
          margin: EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.network(
                controller.makanan.gambarMakanan,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),

              SizedBox(height: 15),

              Text(
                controller.makanan.namaMakanan,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 5),

              Text(
                "Harga: Rp${controller.makanan.hargaMakanan}",
              ),

              SizedBox(height: 20),

              Text("Jumlah Makanan"),

              TextField(
                controller: txtJumlah,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "Masukkan jumlah",
                ),
              ),

              SizedBox(height: 15),

              ElevatedButton(
                onPressed: () {
                  if (txtJumlah.text.isEmpty) {
                    Get.snackbar(
                      "Peringatan",
                      "Jumlah harus diisi",
                    );
                  } else {
                    int? jumlah = int.tryParse(txtJumlah.text);

                    if (jumlah == null || jumlah <= 0) {
                      Get.snackbar(
                        "Peringatan",
                        "Masukkan jumlah yang benar",
                      );
                    } else {
                      controller.jumlah = jumlah;
                      controller.hitungPembayaran();
                    }
                  }
                },
                child: Text("Bayar"),
              ),

              SizedBox(height: 20),

              Obx(
                () => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Subtotal: Rp${controller.subtotal.value}",
                    ),

                    Text(
                      "PPN 5%: Rp${controller.ppn.value.toStringAsFixed(0)}",
                    ),

                    Text(
                      "Total Bayar: Rp${controller.totalBayar.value.toStringAsFixed(0)}",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
