import 'package:flutter/material.dart';
import 'package:http/http.dart';

class UjiKoneksiPage extends StatefulWidget {
    const UjiKoneksiPage({super.key});

    @override
    State<UjiKoneksiPage> createState() => _UjiKoneksiState();
}

class _UjiKoneksiState extends State<UjiKoneksiPage> {
    @override
    void initState() {
	super.initState();
	ujiKoneksiServer();
    }

    void ujiKoneksiServer() async {
	var urlEndpoint = Uri.parse("https://reqres.in/api/users/99999");

	try {
	    var response = await get(urlEndpoint);

	    if (response.statusCode == 200) {
		print("Aplikasi sukses terhubung ke server!");
		print("Data: ${response.body}");
	    } else {
		print("Koneksi gagal! (${response.statusCode})");
	    }
	} catch (e) {
	    print("Terjadi kesalahan jaringan/sistem ($e)");
	}
    }

    @override
    Widget build(BuildContext context) {
	return Scaffold(
	    appBar: AppBar(title: const Text("Uji koneksi API")),
	    body: const Center(
		child: Text("Cek hasilnya di console!"),
	    ),
	);
    }
}

void main() {
  runApp(const MaterialApp(
    home: UjiKoneksiPage(),
  ));
}
