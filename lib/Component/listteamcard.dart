import 'package:flutter/material.dart';

class ListProdukCard extends StatelessWidget {
  //deklarasi variable penerima
  //klik kanan yg errror
    final String namaKlub;
    final String namaStadion;
  const ListProdukCard ({super.key, required this.namaKlub,required this.namaStadion });

  @override
  Widget build(BuildContext context) {
    return Card(
       elevation: 10,
           child:Container(
            width: double.infinity,
            margin: EdgeInsets.all(10),
            child:Column(
              crossAxisAlignment:CrossAxisAlignment.start,
              children:[
                Text(namaKlub, style: TextStyle(fontSize: 20, )),
                Text(this.namaStadion,style: TextStyle(fontSize: 20, color: const Color.fromARGB(255, 243, 58, 33))),
              ]
            )
           ),
    );
  }
}