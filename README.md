# Projek_Mikrotik_Bridge_Dan_Bandwidth

Nama : Usman Riski Pratama
Kelas : 10
Projek Mikrotik mengenai Bridge dan Bandwidth

Deskripsi Projek :
Proyek ini bertujuan merancang dan mengonfigurasi jaringan lokal (LAN) menggunakan perangkat MikroTik yang menyatukan beberapa interface ke dalam satu bridge agar perangkat berada dalam satu broadcast domain yang sama, sekaligus mengatur distribusi kecepatan internet (bandwidth) agar penggunaan jaringan adil, stabil, dan tidak didominasi oleh satu klien saja.

Topologi jaringan :

![Topologi Jaringan MikroTik](Untitled.png)

Tujuan dibuatnya projek ini :
- Menggabungkan beberapa port Ethernet/WLAN ke dalam satu interface bridge sehingga komunikasi antarperangkat lokal berjalan lancar tanpa banyak subnet terpisah.
- Menerapkan pembatasan dan prioritas bandwidth (menggunakan Simple Queue atau Queue Tree + PCQ) agar upload dan download tetap terkendali saat trafik tinggi.
- Mencegah satu perangkat menghabiskan seluruh kapasitas internet (bandwidth hogging) serta menjaga kestabilan akses untuk kebutuhan prioritas (seperti belajar daring, rapat, atau aplikasi kerja).
