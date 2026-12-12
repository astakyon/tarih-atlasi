# Tarih Atlası

Dünya çapında tarihî yerleşimleri, kültürel miras unsurlarını, tarihî haritaları ve günümüz coğrafyasını birlikte incelemek için geliştirilen açık dijital araştırma prototipi.

## Neler yapabilir?
- Dünya haritasında araştırma noktaları oluşturma; haritaya tıklayarak koordinat alma.
- Tarihî ad, bugünkü/alternatif ad, olası modern eşleşme, yerleşimin iz durumu, kayıt türü, dönem, konum güveni ve kaynak künyesi saklama.
- Kaynak bağlantılarını kayda ekleme.
- Ad, dönem, kaynak ve kayıt türüne göre arama/filtreleme.
- Zaman sürgüsüyle tarih aralığı bilinen kayıtları döneme göre görüntüleme.
- Harita tabanını sokak, açık ton ve uydu görünümü arasında değiştirme.
- Osmanlı dönemi için 1870 ve 1894 tarihli arşiv haritalarını katalogdan açma; kendi harita görselini yükleme.\n- Tarihî haritayı saydam katman olarak güncel haritanın üzerine koyma; iki köşe kontrol noktasıyla yaklaşık coğrafi konumlandırma yapma.
- Kayıtları JSON veya CSV olarak dışa aktarma; JSON dosyasından içe aktarma.
- Kayıtları yerel tarayıcıda saklama; kayıtları düzenleme ve silme.

## Kullanım
GitHub Pages adresinde açın. Yeni kayıt formunu doldurun veya haritada bir noktaya tıklayarak enlem/boylam alanlarını otomatik doldurun. Kayıtlar yalnızca o tarayıcıdaki localStorage alanında saklanır. Cihazlar arası eşitleme veya sunucuya veri gönderimi henüz yoktur.

## Tarihî harita katmanı hakkında
Arşiv kataloğunda Wikimedia Commons üzerinden 1870 tarihli Osmanlı İmparatorluğu haritası ve 1894 tarihli Asya Osmanlı İmparatorluğu haritası bulunur; görseller kaynak arşivden yüklenir, depoya kopyalanmaz. Kaynak sayfasında eser ve lisans bilgisi görülebilir. Kullanıcı ayrıca kendi PNG/JPEG/WebP haritasını yükleyebilir. İki köşe kontrol noktasıyla harita yaklaşık dikdörtgen olarak konumlandırılır. Bu yöntem tam georeferencing değildir: dönme, perspektif, projeksiyon ve yerel deformasyon düzeltmesi yapmaz; RMS hata raporu üretmez. Bilimsel çalışma için QGIS gibi araçlarda GCP tabanlı dönüşüm ve doğruluk raporu gerekir.

## Bilimsel kayıt ilkesi
Güncel haritada görünmeyen bir yerin terk edildiği veya yok olduğu varsayılmamalıdır. Tarihî isim, alternatif ad, kaynak künyesi, tarih aralığı, konum güveni ve iddia durumu birbirinden ayrı değerlendirilmelidir.

## Teknik sınırlar
Bu sürüm tek sayfalı istemci prototipidir. Merkezi veritabanı, kullanıcı hesapları, çok kullanıcılı katkı, moderasyon ve kaynak doğrulama servisi henüz bağlı değildir. Leaflet ve harita altlıkları internet bağlantısı gerektirir. Tarayıcı verilerini temizlemek yerel kayıtları silebilir; düzenli JSON dışa aktarımı önerilir.
\n\n## İlk başvuru arşivleri\n- Library of Congress Ottoman cartographic materials: https://guides.loc.gov/ottoman-turkish/maps\n- 17. yüzyıl Osmanlı İmparatorluğu haritası (LOC): https://www.loc.gov/item/2021668591/\n- 1886 Doğu Sorunu haritası (LOC): https://www.loc.gov/resource/g7420.ct003773/\n- 1899 idari harita (LOC): https://www.loc.gov/item/2007633930/\n- Wikimedia Commons 19. yüzyıl Osmanlı haritaları: https://commons.wikimedia.org/wiki/Category:19th-century_maps_of_the_Ottoman_Empire\n