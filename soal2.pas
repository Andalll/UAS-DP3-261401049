program SetoranTabungan;
uses crt;
var 
    min, jumlah, i, n : integer;
    tabungan : array[1..50] of integer;


begin
    clrscr;
    write('Masukkan banyak tabungan: ');
    readln(n);
    for i := 1 to n do
    begin
        write('Masukkan tabungan ke-', i, ': ');
        readln(tabungan[i]);
    end;

    jumlah := 0;
    min := tabungan[1];
    for i := 1 to n do
    begin
        jumlah := jumlah + tabungan[i];
        if tabungan[i] < min then
            min := tabungan[i];
    end;

    writeln;
    writeln('Tabungan');
    writeln('Total tabungan: ', jumlah);
    writeln('Rata-rata di tabung: ', (jumlah/n):0:2);
    writeln('Nominal terkecil ditabung: ', min);

    readln;
end.