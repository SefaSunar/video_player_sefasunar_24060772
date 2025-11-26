Video Oynatıcı Ödevi 

Bu ödev, ödev metininde de belirtilildiği gibi, video_player paketini kullanarak basit bir video oynatıcı yapmak için  yapıldı. Uygulama, video açıp kapatma, loop, sesini ayarlama ve ileri geri sarma gibi temel kontrolleri içeriyor; yani çalışıyor. Bütün kontrolleri ekranın ortasında topladım.
video_player paket (version 2.8.3) paketi kullanıldı.`flutter pub get` ile de paketleri yükledim




## Uygulamanın yapabildikleri:

Video Oynatma: Belirtilen URL'deki videoyu oynatır.
Oynat/Duraklat Kontrolü Tek bir butonla oynatma ve duraklatma arasında geçiş.
Ses Kontrolü: Sesi anında açıp kapatma.
Döngü (Loop) Kontrolü: Video bittiğinde tekrar baştan başlamasını sağlar.
Hızlı Sarma: Kontrol butonları ile +10 saniye ileri ve -10 saniye geri sarma.
Zaman Çubuğu : Slider'ı sürükleyerek videonun herhangi bir anına atlama (seekTo).
Durum Gösterimi: Yüklenirken `CircularProgressIndicator` gösterir, hata olursa mesaj verir.

##  Kullanılan Paket

Sadece tek paket kullandım:

```yaml
dependencies:
  video_player: ^2.9.1 # 