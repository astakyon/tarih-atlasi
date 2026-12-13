# Tarih Atlası

**Güncel sürüm: v2.1.0** · [Canlı site](https://astakyon.github.io/tarih-atlasi/)

Dünya çapında tarihî yerleşimleri, kültürel miras unsurlarını, tarihî haritaları ve günümüz coğrafyasını birlikte incelemek için geliştirilen açık dijital araştırma prototipi.

## Neler yapabilir?
- Dünya haritasında araştırma noktaları oluşturma; haritaya tıklayarak koordinat alma.
- Tarihî ad, bugünkü/alternatif ad, olası modern eşleşme, yerleşimin iz durumu, kayıt türü, dönem, konum güveni ve kaynak künyesi saklama.
- Kaynak bağlantılarını kayda ekleme.
- Ad, dönem, kaynak ve kayıt türüne göre arama/filtreleme.
- Zaman sürgüsüyle tarih aralığı bilinen kayıtları döneme göre görüntüleme.
- Harita tabanını sokak, açık ton ve uydu görünümü arasında değiştirme.
- Tarihî harita görselini geçici saydam katman olarak yükleme.
- Kayıtları JSON veya CSV olarak dışa aktarma; JSON dosyasından içe aktarma.
- Kayıtları yerel tarayıcıda saklama; kayıtları düzenleme ve silme.

## Kullanım
GitHub Pages adresinde açın. Yeni kayıt formunu doldurun veya haritada bir noktaya tıklayarak enlem/boylam alanlarını otomatik doldurun. Kayıtlar yalnızca o tarayıcıdaki localStorage alanında saklanır. Cihazlar arası eşitleme veya sunucuya veri gönderimi henüz yoktur.

## Tarihî harita katmanı hakkında
Yüklenen resim mevcut harita görünümünün sınırlarına yaklaşık yerleştirilir. Bu işlem coğrafi referanslandırma (georeferencing) değildir. Bilimsel karşılaştırma için kontrol noktalarıyla koordinat dönüşümü ve hata raporu üreten bir georeferencing iş akışı gereklidir.

## Bilimsel kayıt ilkesi
Güncel haritada görünmeyen bir yerin terk edildiği veya yok olduğu varsayılmamalıdır. Tarihî isim, alternatif ad, kaynak künyesi, tarih aralığı, konum güveni ve iddia durumu birbirinden ayrı değerlendirilmelidir.

## Teknik sınırlar
Bu sürüm tek sayfalı istemci prototipidir. Merkezi veritabanı, kullanıcı hesapları, çok kullanıcılı katkı, moderasyon ve kaynak doğrulama servisi henüz bağlı değildir. Leaflet ve harita altlıkları internet bağlantısı gerektirir. Tarayıcı verilerini temizlemek yerel kayıtları silebilir; düzenli JSON dışa aktarımı önerilir.

## Harita arşivi
- [1870 dönemi Osmanlı coğrafyası (1912 atlası)](https://commons.wikimedia.org/wiki/File:Ottoman_Empire_1870.jpg)
- [1894 Asya Osmanlı haritası](https://commons.wikimedia.org/wiki/File:Map_of_the_Asian_Ottoman_Empire.jpg)
- [Kongre Kütüphanesi Osmanlı harita koleksiyonu](https://guides.loc.gov/ottoman-turkish/maps)

İki noktayla yaklaşık hizalama ve saydamlık ayarı desteklenir; hassas coğrafi referanslandırma henüz yoktur.

## Proje belgeleri
- [Releases](https://github.com/astakyon/tarih-atlasi/releases)
- [Değişiklik geçmişi](CHANGELOG.md)
- [Konumlandırma kılavuzu](docs/ALIGNMENT.md)
- [Teknik mimari](docs/ARCHITECTURE.md)
- [Katkı rehberi](CONTRIBUTING.md)

## Sürüm geçmişi
## v2.1.0 — Bulut hazırlığı ve mobil web
- PostgreSQL/PostGIS şeması ve kullanıcıya özel RLS politikaları.
- Supabase e-posta üyelik/giriş ve isteğe bağlı yedekleme arayüzü.
- Bulut yapılandırılmadığında yerel mod korunur.
- PWA manifesti, simge ve çevrimdışı uygulama kabuğu; harita karoları ve OCR modelleri önbelleğe alınmaz.
- Bulut sunucusu oluşturulmadı, gerçek kimlik doğrulama ve RLS testleri bekliyor. Ortak düzenleme, moderasyon, gelişmiş AI, 3D ve yerel mobil uygulama tamamlanmadı.

[Bulut kurulum kılavuzu](docs/CLOUD.md)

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

### v1.3.0 — 2026-12-13
- Dört koordinatlı yaklaşık hizalama, kaydırma, ölçekleme, kayıt ve JSON dışa aktarımı.
- Teknik belgeler ve sürüm notları.
- Ön sürüm; yeni tarayıcı testleri ve canlı yayın henüz doğrulanmadı.


### v1.2.0 — 2026-12-13
- Leaflet için ikinci CDN ve harita altlığı durum bildirimi.
- Depolama hatalarında JSON dışa aktarım uyarısı.
- Örnek kayıtları mevcut verileri silmeden yeniden ekleme.
- Arşiv görseli yükleme durum bildirimi.
- Playwright/Chromium tarayıcı testi ve GitHub Actions iş akışı: yedek harita, arama, kayıt ve kalıcılık.
- JavaScript sözdizimi kontrolü başarılı; tarayıcı testi sonucu ve canlı yayın henüz doğrulanmadı.


### v1.1.0 — 2026-12-13
- Harita motoru yüklenmezse bağımsız, yaklaşık kıta çizimli şematik harita; ayrıca `?offline=1` bağlantısı.
- OSM hatalarında CARTO altlığına, CARTO hatalarında şematik haritaya geçiş.
- Yeni tarayıcılarda beş örnek yerleşim kaydı ve doldurulmuş örnek form.
- Batı Trakya ve Anadolu örnek görünüm düğmeleri.
- JavaScript sözdizimi kontrol edildi; canlı tarayıcı ve arşiv görselleri henüz doğrulanmadı.


### v1.0.1 — 2026-12-13
- Haritanın başlamasını engelleyen JavaScript sözdizimi hataları düzeltildi.
- Site başlığına ve altbilgisine sürüm numarası eklendi.
- README ve sürüm geçmişi güncellendi.

### v1.0.0 — İlk sürüm (geriye dönük adlandırma)
- Etkileşimli dünya haritası, araştırma kayıtları, zaman filtresi, arşiv haritaları ve veri aktarımı.

## Sürüm politikası
Her güncellemede site üzerindeki sürüm numarası, README güncel sürüm bilgisi ve sürüm geçmişi birlikte güncellenir. Hata düzeltmeleri PATCH, yeni uyumlu özellikler MINOR, uyumsuz büyük değişiklikler MAJOR numarasını artırır. GitHub commit mesajlarında sürüm belirtilir.

## Yol haritası
- v1.2.0: [Otomatik tarayıcı testleri](https://github.com/astakyon/tarih-atlasi/actions) ve canlı yayın doğrulaması.
- v1.3.0: Tarihî harita kütüphanesi.
- v1.4.0: Harita karşılaştırma laboratuvarı.
- v1.5.0: Tarihî yerleşim araştırmaları.
- v1.6.0: Yapay zekâ entegrasyonu.
- v2.1.0: Merkezi araştırma platformu.
- v3.0.0: Küresel tarih atlası.

- Hassas kontrol noktalarıyla harita referanslandırma.
- Tarihî ve güncel yer adlarının kaynaklı eşleştirilmesi.
- Batı Trakya pilot araştırması; coğrafyadan bağımsız veri modeli.
- Merkezi veritabanı, kullanıcı hesapları ve katkı denetimi.

## v2.1.0 — Araştırma incelemesi
- Yönetici tarafından atanan editörler, gerekçeli karar ve onaylı katalog RPC'leri.
- Kaynaklı yerel kaydı incelemeye gönderme arayüzü.
- Sunucu bağlantısı ve gerçek yetki izolasyonu testi bekliyor.
