## How it works

Core 8051 dengan pipeline. Program tersimpan di `rom.v`, isi register ACC tampil di `uo_out`.

## How to test

Beri clock 10 MHz lalu reset. Program contoh menghitung 5 + 3, sehingga `uo_out` menjadi 0x08.

## External hardware

LED pada `uo_out`.
