program menuTransaksi;
uses crt;
var
    pilih : integer;
    saldo, tunai, tarik : longint;
    isCukup : boolean;

procedure cekSaldo();
begin
    writeln;
    writeln('Saldo Anda: ', saldo);
    write('Tekan Enter untuk melanjutkan...');
    readln;
    writeln;
end;

procedure setorTunai();
begin
    writeln;
    writeln('Setor Tunai');
    write('Masukkan jumlah ingin di setor: ');
    readln(tunai);
    saldo := saldo + tunai;
    writeln('Berhasil di setor!');
    write('Tekan Enter untuk melanjutkan...');
    readln;
    writeln;
end;

procedure tarikTunai();
begin
    writeln;
    writeln('Tarik Tunai');
    isCukup := false;
    repeat
        write('Masukkan jumlah yang ingin di tarik: ');
        readln(tarik);
        if saldo < tarik then
            writeln('Saldo tidak mencukupi!')
        else
            isCukup := true;
    until (isCukup);
    
    saldo := saldo - tarik;
    writeln('Berhasil di tarik!');
    write('Tekan Enter untuk melanjutkan...');
    readln;
    writeln;
end;

begin
    clrscr;
    saldo := 500000;
    repeat
    writeln('Menu Simulasi Transaksi');
    writeln('1. Cek Saldo');
    writeln('2. Setor Tunai');
    writeln('3. Tarik Tunai');
    writeln('4. Keluar');
    write('Masukkan pilihan (1-4): ');
    readln(pilih);

    case pilih of
        1: cekSaldo();
        2: setorTunai();
        3: tarikTunai();
    end;
    until (pilih = 4);

    writeln;
    writeln('Terima Kasih!');
end.