# Glance Yerel

[Glance](https://github.com/jonnyoo/glance) v1.3.0'ın kişisel kullanım için değiştirilmiş sürümü: Mac'in kilidini kamerayla, yüz tanıyarak açar. Intel Mac ve macOS 15'te denendi. Orijinal açıklama: [README.original.md](README.original.md).

## Değişiklikler

- Yüz kaydı 9 yerine 5 yön ister (düz, sol, yukarı, sağ, aşağı); düz bakıştan sonra sıra serbesttir.
- Baş açısı, kullanıcının normal duruşuna göre ölçülür. Açı, bekleme süresi ve görüntü kalitesi sınırları gevşetildi.
- Yüz kaydı yönergeleri Türkçe; ölçümler `local.glance.custom` günlüğüne yazılır.
- Otomatik güncelleme kapalı, yoksa orijinal sürüm bunun üstüne yazar.
- Uygulama kimliği `local.glance.custom`.

## Güvenlik

- Yüz ve şifre verisini çözen anahtar, Apple sertifikası olmadan Touch ID/Mac şifresi onayına bağlanamıyor; normal Anahtar Zinciri'nde durur. **Orijinalinden zayıftır.**
- 2D kamera kullanır, Face ID değildir. Bir video onu kandırabilir.
- Yüz eşleştirme eşiği değiştirilmedi.

## Derleme ve kurulum

Xcode gerekir.

```bash
./build.sh
```

`build/Glance Yerel.app` dosyasını Uygulamalar'a taşı. Her yeni derlemenin imzası değişir: **Erişilebilirlik** listesinden eski kaydı silip izni yeniden ver.

## Lisans

[MIT](LICENSE) © Jonathan Zhou
