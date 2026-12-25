# CODESYS CNC

CODESYS 3.5 için çevrimdışı bir Structured Text (ST) başlangıç projesi.
Örnek program, operatörün her adım komutunda bir NC bloğunu tamamlanmış sayar.
Beşinci adımda `xDone` etkinleşir. Sıfırlama yeni bir tur başlatır.

**Kapsam:** Sayaç NC dosyasını okumaz. G kodu yorumlama, interpolasyon,
SoftMotion bağlantısı, fiziksel I/O ve eksen kontrolü henüz yoktur.
Örnek NC dosyası hareket komutları içerir ve yalnızca çevrimdışı inceleme içindir.

## İlk deneme

1. [CODESYS kurulum kılavuzunu](docs/codesys.md) izleyerek
   [CncPreview.xml](codesys/CncPreview.xml) içindeki nesneleri boş bir uygulamaya aktarın.
2. Simülasyonda `PLC_PRG.xStep` değerini önce `TRUE`, sonra `FALSE` yapın.
   `PLC_PRG.fbPreview.uiCompleted` değeri 1 olmalıdır.
3. Dört kez daha tekrarlayın. `fbPreview.xDone` artık `TRUE` olmalıdır.
   `xReset` değerini bir çevrim boyunca `TRUE` yaparak sayacı sıfırlayın.

## Dosyalar

| Dosya | Görev |
| --- | --- |
| [PLC_PRG.st](plc/pous/PLC_PRG.st) | Her çevrimde sayacı çağırır ve örneğin blok sayısını belirler. |
| [FB_CncPreview.st](plc/pous/FB_CncPreview.st) | Yükselen kenarları sayar, sıfırlama ve üst sınırı yönetir. |
| [square.nc](cnc/examples/square.nc) | XY düzleminde dört kenar ve program sonu için beş örnek blok içerir. |
| [PRG_TestCncPreview.st](tests/PRG_TestCncPreview.st) | Ayrı bir sayaç örneğinde yedi kontrol çalıştırır. |
| [CncPreview.xml](codesys/CncPreview.xml) | Üç ST nesnesinin PLCopen XML biçimindeki kopyasıdır. |

## Kaynakları güncelleme

ST dosyalarını ve XML kopyasını aynı commit içinde güncelleyin. Python 3 ile
depo kökünden aşağıdaki komutu çalıştırarak bildirimleri ve program gövdelerini
karşılaştırabilirsiniz. Ek paket gerekmez.

```sh
python3 tests/check_sources.py -v
```

Bu kontrol başlangıç örneğindeki basit değişken bildirimlerini destekler.
CODESYS derlemesi ve davranış testleri için [simülasyon adımlarını](docs/codesys.md) izleyin.
