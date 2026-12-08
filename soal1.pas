program perulangan;
uses crt;
var
  i, n, jumlah : integer;
  isNBenar : boolean;


begin
  clrscr;
  isNBenar := false;
  jumlah := 0;
  repeat
    write('Masukkan angka (1-100): '); 
    readln(n);
    if (n >= 1) and (n <= 100) then
      isNBenar := true
    else
      writeln('Angka harus antara 1 sampai 100!');
  until isNBenar;

    i := 1;
    while i < (n + 1) do
    begin
        if not ((i mod 2 = 0) and (i mod 4 <> 0)) then
        begin
            i := i + 1;
            continue;
        end;
        write(' ', i);
        jumlah := jumlah + i;
        i := i + 1;
    end;

  writeln;
  writeln('Jumlah: ', jumlah);
end.
