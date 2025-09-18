// class Mobil{
//     String merek;
//     String model;
//     int tahunProduksi;

//     Mobil(this.merek, this.model, this.tahunProduksi);

//     void infoMobil(){
//         print("================================================");
//         print("Merek: $merek");
//         print("Model: $model");
//         print("Tahun Produksi: $tahunProduksi");
//         print("================================================");
//     }
// }

// void main(){
//     var mobil1 = Mobil("Toyota", "Avanza", 2020); // membuat objek utama(1)
//     var mobil2 = Mobil("Honda", "Civic", 2021); // membuat objek utama(2)
//     var mobil3 = Mobil("Lexus", "RX 350", 2022); // membuat objek utama(3)

//     mobil1.infoMobil();
//     mobil2.infoMobil();
//     mobil3.infoMobil();
// }


// Contoh pewarisan(Lanjutan)
// - Program Utama


// Definisi Class Dasar "Kendaraan"

// class Kendaraan{
//     String merek;
//     int tahunProduksi;
    
//     Kendaraan(this.merek, this.tahunProduksi);

//     void infoKendaraan(){
//         print("================================================");
//         print("Merek: $merek");
//         print("Tahun Produksi: $tahunProduksi");
//         print("================================================");
//     }
// }

// class Mobil extends Kendaraan{
//     int jumlahPintu;
    
//     Mobil(String merek, int tahunProduksi, this.jumlahPintu) : super(merek, tahunProduksi);
    
    
//     void infoMobil(){
//         print("================================================");
//         print("Merek: $merek");
//         print("Tahun Produksi: $tahunProduksi");
//         print("Jumlah Pintu: $jumlahPintu");
//         print("================================================");
//     }
// }

// void main(){
//     var kendaraan = Mobil('Toyota',2024,4);
//     kendaraan.infoKendaraan();
//     kendaraan.infoMobil();
// }

// Contoh Polimorfisme

// class Hewan{
//     void suara() {
//         print("Hewan Membuat Suara Tertentu");
//     }
// }

// class Kucing extends Hewan{
//     void suara() {
//         print("Meong!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!");
//     }
// }

// class Anjing extends Hewan{
//     void suara() {
//         print("Guk Guk!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!");
//     }
// }

// void main(){
//     Hewan hewan1 = Kucing();
//     Hewan hewan2 = Anjing();

//     hewan1.suara();
//     hewan2.suara();
// }

// Contoh Enkapsulasi

// class Mahasiswa{
//     String _nama;
//     int _umur;

//     // Konstruktor
//     Mahasiswa(this._nama, this._umur);

//     // Getter Untuk Nama
//     String get nama => _nama;

//     // Setter Untuk Nama
//     set nama(String value){
//         if(value.isNotEmpty){
//             _nama = value;
//         }
//     }

//     // Getter Untuk Umur
//     int get umur => _umur;

//     // Setter Untuk Umur
//     set umur(int value){
//         if(value >= 17 && value <= 40){
//             _umur = value;
//         }
//     }
    
    
// }

// void main(){
//     var mahasiswa = Mahasiswa("John", 20);
//     // Menggunakan Getter
//     print("================================================");
//     print(mahasiswa.nama);
//     print(mahasiswa.umur.toString() + " " + "Tahun");

//     // Menggunakan Setter
//     print("================================================");
//     mahasiswa.nama = "Sigit";
//     mahasiswa.umur = 22;

//     print("================================================");
//     print(mahasiswa.nama); //Nama Diubah
//     print(mahasiswa.umur.toString() + " " + "Tahun"); //Umur Diubah
//     print("================================================");
// }

// Contoh Enkapsulasi Lanjutan

// definisi class abstract "Bentuk"
// abstract class Bentuk{
//     double hitungLuas();
// }

// class Persegi extends Bentuk{
//     double sisi;

//     Persegi(this.sisi);

//     double hitungLuas(){
//         return sisi * sisi;
//     }
// }

// class Lingkaran extends Bentuk{
//     double jariJari;

//     Lingkaran(this.jariJari);

//     double hitungLuas(){
//         return 3.14 * jariJari * jariJari;
//     }
// }

// void main(){
//     var persegi = Persegi(5.0);
//     var luasPersegi = persegi.hitungLuas();
//     print("Luas Persegi : $luasPersegi");

//     var lingkaran = Lingkaran(3.0);
//     var luasLingkaran = lingkaran.hitungLuas();
//     print("Luas Lingkaran : $luasLingkaran");
// }

// Contoh Mixin
mixin Pencatat{
    void catat(String pesan){
        print('Catatan : $pesan');
    }
}

// Kelas "Orang" menggunakan Mixin "Pencatat"
class Orang with Pencatat{
    String nama;

    Orang(this.nama);
    
    void sapa(){
        catat('Halo, nama saya $nama.');
    }
}

void main(){
    var orang = Orang('YANTO');
    orang.sapa();
}
