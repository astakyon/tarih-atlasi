# Tarih Atlası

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
