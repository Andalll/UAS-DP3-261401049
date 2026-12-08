program rekapitulasiNasabah;
uses crt;
type 
    TNasabah = record
        noRek : longint;
        nama : string;
        saldoAwal : longint;
        setoran : longint;
        saldoAkhir : longint;
    end;

var
    n, i: integer;
    daftarNasabah : array[1..30] of TNasabah;


begin
    clrscr;
    write('Masukkan banyak nasabah: ');
    readln(n);

    for i := 1 to n do
    begin
        writeln('Masukkan data nasabah ke-', i, ': ');
        write('No Rekening: ');
        readln(daftarNasabah[i].noRek);
        write('Nama: ');
        readln(daftarNasabah[i].nama);
        write('Saldo Awal: ');
        readln(daftarNasabah[i].saldoAwal);
        write('Setoran: ');
        readln(daftarNasabah[i].setoran);
        daftarNasabah[i].saldoAkhir := daftarNasabah[i].saldoAwal + daftarNasabah[i].setoran;
    end;

    writeln;
    writeln('Rekapitulasi ', n, ' Nasabah');
    for i := 1 to n do
    begin
        writeln('Nasabah ke-',i, ':');
        writeln('No Rekening: ', daftarNasabah[i].noRek);
        writeln('Nama: ', daftarNasabah[i].nama);
        writeln('Saldo Awal: ', daftarNasabah[i].saldoAwal);
        writeln('Setoran: ', daftarNasabah[i].setoran);
        writeln('Saldo Akhir: ', daftarNasabah[i].saldoAkhir);
        write('Tekan Enter untuk melanjutkan...');
        readln;
        writeln;
    end;
end.