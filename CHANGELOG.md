# Değişiklik geçmişi

## v2.0.0 — Bulut hazırlığı ve mobil web
- PostgreSQL/PostGIS şeması ve kullanıcıya özel RLS politikaları.
- Supabase e-posta üyelik/giriş ve isteğe bağlı yedekleme arayüzü.
- Bulut yapılandırılmadığında yerel mod korunur.
- PWA manifesti, simge ve çevrimdışı uygulama kabuğu; harita karoları ve OCR modelleri önbelleğe alınmaz.
- Bulut sunucusu oluşturulmadı, gerçek kimlik doğrulama ve RLS testleri bekliyor. Ortak düzenleme, moderasyon, gelişmiş AI, 3D ve yerel mobil uygulama tamamlanmadı.


## v1.6.0 — Belge okuma laboratuvarı
- İsteğe bağlı tarayıcı OCR (Tesseract.js 6.0.1), Türkçe, Arapça, Yunanca, İngilizce ve Fransızca.
- Düzenlenebilir metin, pilot katalogda yer adı taraması ve TXT dışa aktarımı.
- Arapça modeli Osmanlıca uzman modeli değildir; el yazısı ve PDF desteklenmez.
- OCR motoru ve dil dosyaları dış ağdan yüklenir. Gerçek OCR doğruluğu henüz test edilmedi.


## v1.5.0 — Yerleşim keşif motoru
- Türkçe, modern ve Yunanca adlarla benzerlik araması.
- Trakya ve çevresinden 10 başlangıç araştırma adayı.
- Adayı forma aktarma ve haritada odaklanma.
- Ad benzerliği tarihî kanıt veya güven olasılığı değildir. Kaynaklar başlangıç bağlantılarıdır; arşiv doğrulaması bekleniyor.
- Otomatik arama ve form aktarım testleri.


## v1.4.0 — Afin coğrafi referanslandırma
- Görsel ve güncel harita üzerinde eş kontrol noktaları.
- En az üç noktayla afin dönüşüm; dönüklük, ölçek ve kaydırma.
- EPSG:3857 düzleminde RMS ve nokta hataları, JSON raporu.
- Sayısal sentetik test başarılı; gerçek arşiv doğruluğu ve tarayıcı etkileşimi ayrıca doğrulanmalıdır.
- Şematik yedek haritada afin görüntüleme desteklenmez.


## v1.3.0 — 2026-12-13
- Dört koordinatla harita sınırları, yüzde 1 kaydırma ve yüzde 2 ölçekleme.
- Arşiv haritaları için yaklaşık başlangıç sınırları, yerel hizalama kaydı ve JSON dışa aktarımı.
- Teknik belgeler ve sürüm yayınlama iş akışı.
- Bilimsel georeferencing henüz yoktur; canlı tarayıcı testi bekleniyor.

## v1.2.0
- Harita yükleme alternatifleri ve otomatik tarayıcı testleri.

## v1.1.0
- Şematik yedek harita ve örnek kayıtlar.

## v1.0.1
- JavaScript hata düzeltmeleri ve sürüm göstergesi.

## v1.0.0
- İlk prototip (geriye dönük adlandırma).

## v2.1.0 — Araştırma incelemesi
- Yönetici tarafından atanan editörler, gerekçeli karar ve onaylı katalog RPC'leri.
- Kaynaklı yerel kaydı incelemeye gönderme arayüzü.
- Sunucu bağlantısı ve gerçek yetki izolasyonu testi bekliyor.
