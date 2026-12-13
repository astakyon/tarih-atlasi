# Harita konumlandırma

Arşiv haritasını açın, saydamlığı ayarlayın, dört sınırı girin veya iki köşe seçin. Oklar katmanı boyutunun %1'i kadar kaydırır; ölçek düğmeleri %2 değiştirir. Hizalamayı sakla düğmesi arşiv kimliğine göre tarayıcıda saklar. JSON dışa aktarımı sınırları EPSG:4326 olarak kaydeder.

Başlangıç sınırları görselin doğrulanmış coğrafi kapsamı değildir. Dikdörtgen dönüşüm rotasyon, projeksiyon, kontrol noktası hatası veya RMS hesaplamaz. Şematik yedek harita bilimsel ölçüm için uygun değildir.

## v1.4.0 — Afin coğrafi referanslandırma
- Görsel ve güncel harita üzerinde eş kontrol noktaları.
- En az üç noktayla afin dönüşüm; dönüklük, ölçek ve kaydırma.
- EPSG:3857 düzleminde RMS ve nokta hataları, JSON raporu.
- Sayısal sentetik test başarılı; gerçek arşiv doğruluğu ve tarayıcı etkileşimi ayrıca doğrulanmalıdır.
- Şematik yedek haritada afin görüntüleme desteklenmez.

Görselde bir nokta seçip güncel haritada aynı noktayı tıklayın. En az 3, tercihen 5–8 dağılmış nokta seçin. Üç nokta sıfıra yakın artık verebilir; bağımsız kontrol noktaları gereklidir. RMS projeksiyon metresidir, gerçek arazi hatası değildir.
