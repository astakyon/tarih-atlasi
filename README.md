# Tarih Atlası

Dünya çapında tarihî yerleşimleri, kültürel miras unsurlarını, tarihî haritaları ve günümüz coğrafyasını birlikte incelemek için geliştirilen web prototipi.

## Kapsam
- Anadolu, Balkanlar, Batı Trakya, Kafkasya, Orta Doğu ve diğer coğrafyalarda kullanılabilecek bölgesiz veri yaklaşımı.
- Yerleşim, tarihî eser, arkeolojik alan, tarihî güzergâh ve sözlü tarih kayıtları.
- Günümüz haritası üzerinde konum işaretleme.
- Tarihî harita görselini saydam katman olarak yükleme. İlk yerleştirme yaklaşık konumlandırmadır; bilimsel kullanım için coğrafi referanslandırma gerekir.
- Kayıtları tarayıcıdaki localStorage alanında saklama.

## Çalıştırma
GitHub Pages üzerinden index.html yayımlanabilir veya dosya doğrudan tarayıcıda açılabilir. Harita altlığı ve Leaflet CDN nedeniyle internet bağlantısı gerekir.

## Önemli sınırlamalar
Bu sürüm bir arayüz prototipidir. Kullanıcı hesabı, merkezi veritabanı, moderasyon, kaynak doğrulama ve çok kullanıcılı katkı sistemi henüz bağlı değildir. Girilen kayıtlar yalnızca ilgili tarayıcıda saklanır. Örnek/temsili veri otomatik eklenmez.

Tarihî harita görseli haritanın o anki görünüm sınırlarına yaklaşık oturtulur. Bu, coğrafi referanslandırmanın (georeferencing) yerine geçmez.

## Kaynak ve doğrulama ilkesi
Bir yerin güncel haritalarda görünmemesi, tek başına terk edildiğini veya yok olduğunu kanıtlamaz. İsim varyantları, tarih, harita künyesi, ölçek, kaynak ve konum güven düzeyi ayrı ayrı kaydedilmelidir.
