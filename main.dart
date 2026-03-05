import 'dart:io';

//LOGIKA PENGECEKAN BILANGAN PRIMA BOSKU
void main() {
  List<int> riwayat = [];
  String lanjut = 'y';

  while (lanjut.toLowerCase() == 'y') {
    stdout.write("Masukkan sebuah angka: ");
    int angka = int.parse(stdin.readLineSync()!);

    bool prima = true;

    if (angka <= 1) {
      prima = false;
    } else {
      for (int i = 2; i <= angka ~/ 2; i++) {
        if (angka % i == 0) {
          prima = false;
          break;
        }
      }
    }

    if (prima) {
      print("$angka adalah bilangan PRIMA");
    } else {
      print("$angka bukan bilangan PRIMA");
    }

    riwayat.add(angka);

    stdout.write("Cek angka lagi? (y/n): ");
    lanjut = stdin.readLineSync()!;
  }

  print("\nRiwayat angka yang dicek:");
  for (int angka in riwayat) {
    print("- $angka");
  }
}
