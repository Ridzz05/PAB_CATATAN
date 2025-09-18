class PersegiPanjang{
    double panjang;
    double lebar;

    PersegiPanjang(this.panjang, this.lebar);

    double hitungLuas(){
        return panjang * lebar;
    }
    void infoPersegiPanjang(){
        print('Panjang : ${panjang}');
        print('Lebar : ${lebar}');
        print('HasilLuas : ${hitungLuas()}');
    }   
}

void main(){
    var persegiPanjang = PersegiPanjang(5, 3);
    persegiPanjang.infoPersegiPanjang();
}
