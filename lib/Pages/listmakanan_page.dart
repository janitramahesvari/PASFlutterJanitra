import 'package:janitrapas_14/Controller/listmakanan_controller.dart';
import 'package:janitrapas_14/Component/Listmakanancard.dart';
import 'package:janitrapas_14/controller/listmakanan_controller.dart';
import 'package:janitrapas_14/routes.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';


//buat menghubungkan file
// routes.dart	Mengakses nama route untuk pindah halaman
// material.dart	Menggunakan widget Flutter seperti Scaffold, AppBar, dan Container
// listmakanan_controller.dart	Mengakses data dan logika dari Controller
// get.dart	Menggunakan fitur GetX seperti Get.put, Obx, dan Get.toNamed
// listmakanancard.dart	Memanggil komponen kartu makanan yang bisa digunakan ulang

//membuat class
class ListMakananPage extends StatelessWidget {
  ListMakananPage({super.key});

  //menghubungkan ke controller melalui get x
  final controller = Get.put(ListmakananController);

  //kode tampilan halaman ditulis dalam build

  @override
  Widget build(BuildContext context) {
    //Scaffold adalah kerangka utama halaman.
    return Scaffold(
      appBar: AppBar(title: const Text('List Makanan')),
      //Container berfungsi sebagai wadah untuk mengatur tata letak widget, memberikan jarak menggunakan margin, serta menampung widget lain melalui child.
      body: Container(
        margin: const EdgeInsets.all(10),
        child: Obx(
          //ListView.builder berfungsi untuk menampilkan banyak data dalam bentuk daftar, itemCount menentukan jumlah item yang ditampilkan, itemBuilder membuat tampilan setiap item, index menunjukkan posisi data, dan final makanan menampung data sesuai posisi tersebut.
          () => ListView.builder(
            itemCount: controller.listmakanan.length,
            itemBuilder: (context, index) {
              final makanan = controller.listMakanan[index];
              //listMakanan → nama daftar data di Controller.
              //makanan → nama variabel untuk menampung satu data.

              //fungsi hapus
              return Dismissible(
                key: Key(makanan.id.toString()),
                direction: DismissDirection.endToStart,
                onDismissed: (direction) {
                  controller.listMakanan.removeAt(index);
                },
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  child: const Icon(Icons.delete, color: Colors.white),
                ),

                //InkWell digunakan agar kartu bisa ditekan atau diklik.onTap adalah fungsi yang dijalankan ketika pengguna mengetuk kartu.
                child: InkWell(
                  // onTap: () {
                  //   Get.toNamed(Routes.detail_makanan, arguments: makanan);
                  // },

                  //mengirim nya dr list page nerimanya di detail controller
                  //Get.toNamed() = berpindah halaman menggunakan GetX.

                  //Routes.detail_makanan = tujuan halaman Detail Makanan.

                  //arguments: makanan = mengirim data makanan yang dipilih ke halaman Detail.
                  //berdasarkan componen dan tampungan variabel
                  child: Listmakanancard(
                    namaMakanan: makanan.namaMakanan,
                    hargaMakanan: makanan.hargaMakanan,
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

//no dimissiable
// return InkWell(
//   onTap: () {
//     Get.toNamed(
//       Routes.detail_makanan,
//       arguments: makanan,
//     );
//   },
//   child: Listmakanancard(
//     namaMakanan: makanan.title,
//     jenisMakanan: makanan.cuisine,
//   ),
// );