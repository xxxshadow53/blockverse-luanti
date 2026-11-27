# Kagan_RobCraft

Bu depo, `luanti-org/luanti` 5.18.0 kaynak kodunun Android odaklı bir fork’udur.
Uygulama adı **Kagan_RobCraft**, launcher simgesi özgün kılıç tasarımıdır.

## Markalama

- `applicationId`: `com.kagan.robcraft` (`android/app/build.gradle`)
- Launcher etiketi ve bildirim metinleri: `android/app/src/main/res/values/strings.xml`
- Kılıç simgesi: `android/app/src/main/res/mipmap-*/ic_launcher.png`
  (kaynak konsept: ana projede `concepts/Kagan_RobCraft_icon.png`)
- Java paketi `net.minetest.minetest` olarak bırakılmıştır; JNI sembolleri
  (`Java_net_minetest_minetest_GameActivity_saveSettings`) bu yüzden değişmez.
  `FileProvider` yetkilendirmesi `applicationId` üzerinden çözülür.

## BLOCKVERSE oyun içeriği

`games/kagan_robcraft/` klasörü APK'ya `assets.zip` içinde paketlenir ve ilk
açılışta `UnzipService` tarafından kullanıcı veri dizinine çıkarılır.

- `game.conf` başlığı: `Kagan_RobCraft`
- `mods/blockverse/init.lua`: 25 blok, 12 öğe, 4 alet, 12 biyom, 4 cevher,
  2 dekorasyon, 10 üretim tarifi, 11 mapgen takma adı, 7 karakter kartı
- Dokular: 44 adet özgün 16×16 PNG (`mods/blockverse/textures/`)
- Menü simgesi: `menu/icon.png`
- Varsayılan oyun: `menu_last_game = kagan_robcraft` (paketlenen `minetest.conf`)

## Android 16

`compileSdk 36`, `targetSdkVersion 36`, NDK `30.0.16248370`, `minSdk 28`.
`versionCode` BLOCKVERSE paketiyle birlikte `5180001`'e yükseltildi.

## Derleme

```powershell
$env:JAVA_HOME = 'C:\Users\esen\AppData\Local\Temp\opencode\jdk\extract\jdk-17.0.21.1+2'
Set-Location android
& "$env:JAVA_HOME\bin\java.exe" -classpath "gradle\wrapper\gradle-wrapper.jar" `
  org.gradle.wrapper.GradleWrapperMain assembleArm64-v8aDebug
```

`gettext/msgfmt` bulunmazsa çeviri derlemesi otomatik atlanır; oyun İngilizce
arayüzle çalışır.

## Lisans

Luanti kaynak kodu LGPL-2.1+ ile lisanslıdır. Fork’ta upstream lisans dosyaları
ve kaynak gösterimi korunur. Kılıç simgesi bu fork için özgün olarak üretilmiştir.
