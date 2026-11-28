# BUders Videosu Eşleştirici

Ders notunuzu (PDF) yükleyin; uygulama konuları çıkarır ve [BUders](https://www.buders.com)'teki Türkçe ders videolarından konuyla eşleşenleri **sayfa numarasıyla** listeler.

Bu proje, BUders sahibinin izniyle hazırlanmış bağımsız bir kişisel projedir. Video başlıkları, bağlantıları ve içerikleri BUders'e aittir.

## Çalıştırma (3 adım)

1. **Python 3.11 veya üstü gerekir.** Windows'ta Python yoksa `calistir.bat` bunu fark eder ve sizin onayınızla otomatik kurar (Microsoft'un `winget` aracıyla, yönetici izni gerekmez). İsterseniz kendiniz de kurabilirsiniz: <https://www.python.org/downloads/> (kurulumda *"Add python.exe to PATH"* kutusunu işaretleyin). Mac/Linux'ta Python'u kendiniz kurmalısınız.
2. Bu projeyi indirip bir klasöre çıkarın (GitHub'da **Code → Download ZIP**).
3. **Windows:** `calistir.bat` dosyasına çift tıklayın. ZIP'ten indirdiyseniz önce klasöre çıkarın. Windows *"bilgisayarınızı korudu"* uyarısı gösterirse **Ek bilgi → Yine de çalıştır** deyin.
   **Mac / Linux:** terminali açıp proje klasörüne gidin ve `bash calistir.command` yazın.

İlk açılışta (3-5 dakika sürer, yaklaşık 500 MB yer kaplar, internet gerekir) proje klasörünün içinde `.venv` adlı ayrı bir ortam kurulur ve gerekli kütüphaneler oraya yüklenir, bilgisayarınızın geri kalanına dokunulmaz. Silmek isterseniz proje klasörünü silmeniz yeterlidir. Sonraki açılışlar (birkaç saniye) doğrudan siteyi başlatır. Site tarayıcıda kendiliğinden açılır. **Açılan siyah pencereyi kapatırsanız site de kapanır.**

İlk açılışta ayrıca bir API anahtarı girmeniz gerekir, aşağıdaki [API anahtarı](#api-anahtarı) bölümüne bakın.

## Nasıl kullanılır

1. Dersi seçin (notunuz birden fazla dersin konusunu kapsıyorsa en fazla 3 ders seçilebilir).
2. PDF'leri yükleyin (en fazla 6, aynı anda işlenir). **Yalnızca PDF desteklenir:** Word (`.docx`) ya da PowerPoint (`.pptx`) dosyalarınızı önce PDF'e çevirin (Word/PowerPoint'te *Dosya → Farklı Kaydet → PDF*, ya da güvendiğiniz bir çevrimiçi dönüştürücü; özel/hassas notlarınızı tanımadığınız sitelere yüklemeyin). İsterseniz "Ekstra istek" kutusuna bu analize özel bir yönerge yazın (ör. *Yalnızca işaretli soruların konularını bul*).
3. **Analiz et**'e basın. Her PDF kendi penceresinde, bittiği anda görünür. Pencerenin başlığına tıklayarak açıp kapatabilirsiniz.
4. Sonucu TXT olarak indirebilirsiniz.

## Nasıl çalışır

Uygulama PDF'i bir büyük dil modeline (OpenAI) gönderir. Model PDF'teki konuları çıkarır ve BUders video başlıklarıyla eşleştirir. Videoların içeriği değil, yalnızca başlıkları ve bölüm adları kullanılır.

Her PDF 3 kez taranır: üç taramada da çıkan video kesin sayılır, bir ya da ikisinde çıkan video **MANUEL KONTROL EDİN** ile gösterilir. Eksik video bırakmamak, birkaç fazla (ama işaretli) video göstermekten daha önemli sayılır. Büyük PDF'ler (30 MB üstü) otomatik küçültülür.

## API anahtarı

İlk açılışta `openai_anahtar.txt` dosyası Not Defteri'nde açılır. OpenAI API anahtarınızı (`sk-...` ile başlar, <https://platform.openai.com/api-keys> adresinden alınır) dosyadaki satırların altına yapıştırıp kaydedin ve kapatın. Anahtar yalnızca kendi bilgisayarınızda kalır ve GitHub'a gönderilmez (`.gitignore`). Başka bir şirketin (Gemini, Claude vb.) anahtarı **çalışmaz**.

Bu uygulama OpenAI hesabınıza fatura keser. Bir PDF için maliyet yaklaşık birkaç sent düzeyindedir (sayfa sayısına göre değişir). OpenAI panelinden aylık harcama limiti koymanız önerilir.

## Model

Uygulama, OpenAI hesabınızın kullanabildiği modeller arasından en ucuzunu kendisi seçer: sırayla **luna → sol → astra** (her katmanın hesabınızdaki en yeni sürümü). Luna bulunamazsa daha pahalı bir model kullanılır ve sitede uyarı görürsünüz. Belirli bir modeli kullanmak için `.streamlit/secrets.toml` dosyasına (örnek: `.streamlit/secrets.toml.example`) `MODEL = "model-adı"` yazın.

**Sınırlar:**
- Yalnızca **OpenAI** API anahtarıyla çalışır.
- Çok uzun (yaklaşık 100+ sayfa) PDF'lerde analiz yavaş olabilir (birkaç dakika sürebilir) ve sonuçlar eksik kalabilir.
- Luna'dan daha pahalı modeller (sol, astra) kullanılırsa maliyet belirgin biçimde artar.
- Eşleştirme yalnızca video başlıklarına dayandığı için sonuç her zaman kesin değildir. Bazı derslerde ya da dağınık notlarda kalite düşebilir.

## Dosyalar

| Dosya | Görevi |
|---|---|
| `calistir.bat`, `calistir.command` | Kurulum ve başlatma |
| `app.py` | Streamlit arayüzü |
| `eslestirme.py` | Prompt, OpenAI çağrısı, 3 taramanın birleştirilmesi, model seçimi |
| `video_listesi.csv` | BUders video listesi |
| `tema.css` | Site görünümü |
| `requirements.txt` | Python kütüphaneleri |

## Lisans

Kod [MIT lisansı](LICENSE) ile paylaşılmıştır. `video_listesi.csv` içindeki içerik BUders'e aittir.
