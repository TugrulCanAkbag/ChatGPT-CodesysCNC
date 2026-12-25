# CODESYS 3.5 ile çevrimdışı deneme

## İçe aktarma

1. **File → New Project → Standard project** ile boş bir proje oluşturun.
   Simülasyonu destekleyen bir hedef ve Structured Text (ST) seçin.
2. **Application** altında otomatik oluşan boş `PLC_PRG` varsa isim çakışmasını
   önlemek için yalnızca bu boş nesneyi kaldırın. Var olan bir uygulamanın
   kodunu değiştirmeden, yeni projede çalışın.
3. **Application** seçiliyken **Project → Import PLCopenXML** komutuyla
   [CncPreview.xml](../codesys/CncPreview.xml) dosyasını seçin.
   `FB_CncPreview`, `PLC_PRG` ve `PRG_TestCncPreview` nesnelerini içe aktarın.
4. **Task Configuration → MainTask** altında `PLC_PRG` çağrısının tam bir kez
   bulunduğunu kontrol edin. Gerekirse çağrıyı yeniden ekleyin.
5. **Build → Build** ile derleyin. Yalnızca **Online → Simulation** etkin
   olduğunda simülasyonu başlatın. Fiziksel bir kontrolöre bağlanmayın.

XML dosyası sadece program nesnelerini içerir. Cihaz ve görev ayarları
CODESYS projesinde tutulur. İsterseniz oluşturduğunuz projeyi
`codesys/CncPreview.project` adıyla kaydedebilirsiniz.

XML aktarımı kullanılamıyorsa ST dosyalarındaki adlarla bir fonksiyon bloğu
ve iki program oluşturun. Her dosyada ilk satırdan son `END_VAR` satırına kadar
olan kısmı bildirim alanına, devamını uygulama alanına kopyalayın.
Dosya sonundaki `END_PROGRAM` veya `END_FUNCTION_BLOCK` satırını atlayın.

## Test programı

Simülasyon projesinin `MainTask` görevine `PRG_TestCncPreview` çağrısını
ekleyin ve yeniden derleyin. Program ilk çevrimde kendi `fbTest` örneğini
kullanır. `xFinished = TRUE` ve `uiFailures = 0` birlikte beklenir.
Yeniden denemek için simülasyonda uygulamayı başlangıç değerlerine sıfırlayın.

| Kontrol | Beklenen sonuç |
| --- | --- |
| İlk çevrim | Sayaç 0, tamamlanma kapalı |
| Adım basılı tutulur | Sayaç yalnızca bir kez artar |
| İkinci yükselen kenar, hedef 2 | Sayaç 2, tamamlanma açık |
| Tamamlandıktan sonra bir adım daha | Sayaç 2 olarak kalır |
| Hedef 1’e indirilir | Sayaç 1’e düşer |
| Adım ve sıfırlama aynı anda gelir, adım basılı kalır | Sayaç 0 olarak kalır |
| Hedef 0 iken adım verilir | Sayaç 0, tamamlanma kapalı |

## NC örneğini okuma

[Örnek kare](../cnc/examples/square.nc) için başlangıç noktasını (0, 0)
ve koordinatları mutlak kabul edin. Beklenen yol (10, 0) → (10, 10) →
(0, 10) → (0, 0) şeklindedir. Son blok `M30` program sonunu temsil eder.
`PLC_PRG` içindeki `uiBlockCount := 5` bu beş satıra elle eşlenmiştir.
Dosyayı değiştirmek sayacı otomatik olarak güncellemez.

Gerçek bir CNC uygulamasına geçmeden önce hedef denetleyiciyi, CODESYS ve
SoftMotion CNC sürümlerini, eksen kinematiğini, birimleri, hareket sınırlarını
ve görev zamanlamasını belirleyin. Örnekteki koordinatlar ve ilerleme değeri
bir makine için seçilmemiştir.
