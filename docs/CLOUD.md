# Merkezi altyapı

Supabase projesi oluşturun; SQL Editor üzerinden migrations dosyasını bir kez çalıştırın. Authentication bölümünde e-posta doğrulamasını etkinleştirin ve GitHub Pages adresini izinli yönlendirme adresi yapın. assets/cloud-config.js içine proje URL ve publishable (veya anon) anahtarı girin. Service role anahtarını asla istemciye koymayın. Kayıtlar kullanıcıya özel RLS ile korunur. Yedekleme ve geri yükleme manuel; ortak düzenleme ve moderasyon henüz yoktur. Gerçek sunucuda iki farklı hesapla izolasyon testi yapmadan üretime açmayın.

İkinci migration dosyasını ilkinden sonra çalıştırın. Editör ataması yalnızca SQL yönetici hesabıyla atlas_editors tablosuna doğrulanmış kullanıcı UUID eklenerek yapılır. Yayın öncesi iki araştırmacı ve bir editör hesabıyla yetki testleri zorunludur.
