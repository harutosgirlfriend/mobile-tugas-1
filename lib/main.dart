import 'package:flutter/material.dart';

void main() {
  runApp(Artemis());
}

class Artemis extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tugas 1',
      debugShowCheckedModeBanner: false,
      home: Home(),
    );
  }
}

class Home extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    void _muncul_pesan(String jenis, pesan) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          duration: const Duration(minutes: 1),
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.only(
            bottom: 100,
          ), // BENAR, hanya sisi bawah yang 100
          backgroundColor: const Color.fromARGB(255, 255, 255, 255),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0),
          ),
          content: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  "Edit " + jenis,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10.0),
                TextFormField(
                  initialValue: pesan,
                  decoration: InputDecoration(
                    border: UnderlineInputBorder(),
                    filled: true,
                    labelText: jenis,
                  ),
                ),
              ],
            ),
          ),

          action: SnackBarAction(
            onPressed: () {},
            textColor: const Color.fromARGB(255, 97, 155, 4),
            label: 'OK',
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 97, 155, 4),
        leading: Icon(Icons.person),
        title: Text('Profil'),
        actions: [
          PopupMenuButton(
            itemBuilder: (BuildContext context) {
              return [
                PopupMenuItem(
                  child: Row(
                    children: [Icon(Icons.settings, color: Colors.grey), Text(' Pengaturan') ],
                  ),
                ),
                PopupMenuItem(child: Row(
                    children: [Icon(Icons.notifications,color: Colors.grey), Text(' Notifikasi') ],
                  ),),
                PopupMenuItem(child: Row(
                    children: [Icon(Icons.privacy_tip_sharp, color: Colors.grey), Text(' Privasi') ],
                  ),),
                PopupMenuItem(child: Row(
                    children: [Icon(Icons.language, color: Colors.grey), Text(' Bahasa') ],
                  ),),
              ];
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              Container(
                width: 300,
                height: 200,
                margin: const EdgeInsets.symmetric(
                  horizontal: 10.0,
                  vertical: 15.0,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15.0),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],

                  image: const DecorationImage(
                    image: AssetImage('images/background.jpg'),
                    fit: BoxFit.cover,
                    opacity: 0.7,
                  ),
                ),

                child: Column(
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      margin: const EdgeInsets.symmetric(
                        horizontal: 10.0,
                        vertical: 15.0,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: AssetImage('images/kuronuma.jpg'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Text(
                      "Dyah Ayu Etikawati",
                      style: TextStyle(
                        fontSize: 10.0,
                        fontWeight: FontWeight.bold,
                        color: const Color.fromARGB(255, 255, 255, 255),
                      ),
                    ),
                    Text(
                      "Beauty | Brain | Behavior",
                      style: TextStyle(
                        fontSize: 8.0,
                        fontWeight: FontWeight.w500,
                        color: const Color.fromARGB(255, 255, 255, 255),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 300,

                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Edit Profil"),
                      IconButton(
                        onPressed: () {},
                        iconSize: 20.0,
                        icon: Icon(Icons.edit),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                width: 300,

                margin: const EdgeInsets.symmetric(
                  horizontal: 10.0,
                  vertical: 5.0,
                ),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 204, 203, 200),
                  borderRadius: BorderRadius.circular(15.0),
                ),
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.all(10.0),
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15.0),
                      ),
                      elevation: 2,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          InkWell(
                            onTap: () {
                              _muncul_pesan("Nama", "Dyah Ayu Etikawati");
                              
                            },
                            child: const ListTile(
                              leading: Icon(Icons.person, color: Colors.grey),
                              title: Text(
                                'Nama',
                                style: TextStyle(fontSize: 16),
                              ),
                              subtitle: Text(
                                "Dyah Ayu Etikawati",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.black54,
                                ),
                              ),
                              trailing: Icon(Icons.chevron_right),
                            ),
                          ),

                          const Divider(height: 1, indent: 16, endIndent: 16),

                          InkWell(
                            onTap: () {
                              _muncul_pesan("Nim", "23.230.0026");
                            },
                            child: const ListTile(
                              leading: Icon(Icons.list, color: Colors.grey),
                              title: Text(
                                'Nim',
                                style: TextStyle(fontSize: 16),
                              ),
                              subtitle: Text(
                                "23.230.0026",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.black54,
                                ),
                              ),
                              trailing: Icon(Icons.chevron_right),
                            ),
                          ),
                          const Divider(height: 1, indent: 16, endIndent: 16),

                          InkWell(
                            onTap: () {
                              _muncul_pesan("Fakultas", "Sistem Informasi");
                            },
                            child: const ListTile(
                              leading: Icon(
                                Icons.apartment,
                                color: Colors.grey,
                              ),
                              title: Text(
                                'Fakultas',
                                style: TextStyle(fontSize: 16),
                              ),
                              subtitle: Text(
                                "Sistem Informasi",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.black54,
                                ),
                              ),
                              trailing: Icon(Icons.chevron_right),
                            ),
                          ),
                          const Divider(height: 1, indent: 16, endIndent: 16),

                          InkWell(
                            onTap: () {
                              _muncul_pesan(
                                "Program studi",
                                "Sistem Informasi",
                              );
                            },
                            child: const ListTile(
                              leading: Icon(
                                Icons.book_outlined,
                                color: Colors.grey,
                              ),
                              title: Text(
                                'Program Studi',
                                style: TextStyle(fontSize: 16),
                              ),
                              subtitle: Text(
                                "Sistem Informasi", // Nilai data
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.black54,
                                ),
                              ),
                              trailing: Icon(Icons.chevron_right),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              _muncul_pesan("Alamat", "Batang, Kandeman");
                            },
                            child: const ListTile(
                              leading: Icon(
                                Icons.location_on_outlined,
                                color: Colors.grey,
                              ),
                              title: Text(
                                'Alamat',
                                style: TextStyle(fontSize: 16),
                              ),
                              subtitle: Text(
                                "Kandeman, Batang", // Nilai data
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.black54,
                                ),
                              ),
                              trailing: Icon(Icons.chevron_right),
                            ),
                          ),

                          const Divider(height: 1, indent: 16, endIndent: 16),

                          InkWell(
                            onTap: () {
                              _muncul_pesan(
                                "Email",
                                "dyahayuetikawati@gmail.com",
                              );
                            },
                            child: const ListTile(
                              leading: Icon(Icons.email, color: Colors.grey),
                              title: Text(
                                'Email',
                                style: TextStyle(fontSize: 16),
                              ),
                              subtitle: Text(
                                "dyahayuetikawati@gmail.com", // Nilai data
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.black54,
                                ),
                              ),
                              trailing: Icon(Icons.chevron_right),
                            ),
                          ),
                          const Divider(height: 1, indent: 16, endIndent: 16),

                          InkWell(
                            onTap: () {
                              _muncul_pesan("No Hp", "08329355704");
                            },
                            child: const ListTile(
                              leading: Icon(Icons.phone, color: Colors.grey),
                              title: Text(
                                'No Hp',
                                style: TextStyle(fontSize: 16),
                              ),
                              subtitle: Text(
                                "08329355704", // Nilai data
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.black54,
                                ),
                              ),
                              trailing: Icon(Icons.chevron_right),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.message), label: 'Pesan'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],

        selectedItemColor: const Color.fromARGB(255, 97, 155, 4),
        onTap: (int index) {},
        unselectedItemColor: Colors.grey,
      ),
    );
  }
}
