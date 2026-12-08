program fungsiBungan;
uses crt;
var
    nama : string;
    saldo, bunga: longint;

function hitungBunga(saldo: longint):longint;
begin
    if saldo >= 1000000 then
        hitungBunga := 5
    else
        hitungBunga := 2;
end;

procedure tampilSaldoAkhir(nama : string; saldo, bunga : longint);
begin
    writeln;
    writeln('Saldo Akhir');
    writeln('Nama : ', nama);
    writeln('Bunga: ', bunga, '%');
    writeln('Saldo Akhir: ', (saldo + (saldo * (bunga/100))):0:2);
end;

begin
    clrscr;
    write('Masukkan nama anda: ');
    readln(nama);
    write('Masukkan saldo: ');
    readln(saldo);
    bunga := hitungBunga(saldo);
    tampilSaldoAkhir(nama, saldo, bunga);
    readln;
end.