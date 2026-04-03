# 🚀 EduTech Flutter Login Page

Bu proje, **EduTech** eğitim süreci kapsamında geliştirilmiş; modern tasarım trendlerini (Glassmorphism), gelişmiş UI efektlerini ve sağlam bir kod mimarisini bir araya getiren profesyonel bir giriş sayfası uygulamasıdır.

## 📱 Ekran Görüntüleri

<p align="center">
  <img src="ss/1.png" width="45%" />
  <img src="ss/2.png" width="45%" />
</p>

## ✨ Öne Çıkan Özellikler

*   **Glassmorphism Design:** Şeffaf, buzlu cam efekti sunan modern `GlassContainer` yapısı.
*   **Dinamik UI Efektleri:** Arka planda `GlowCircle` (ışık hüzmeleri) ve `SparkleEffect` (parıltı efekti) ile canlı bir kullanıcı deneyimi.
*   **Validator Sistemi:** E-posta formatı ve şifre uzunluğu (6-16 karakter) için gelişmiş doğrulama mekanizması.
*   **Responsive Tasarım:** Farklı ekran boyutlarına tam uyumlu `SingleChildScrollView` ve `SafeArea` kullanımı.
*   **Modern Temalandırma:** Material 3 ve özel Dark Theme (Koyu Tema) entegrasyonu.
*   **Kod Düzeni:** Temiz kod prensiplerine uygun, widget bazlı modüler mimari.

## 🛠 Kullanılan Teknolojiler

*   **Framework:** Flutter 3.x
*   **Language:** Dart
*   **Design Pattern:** Clean Architecture (Feature-based folder structure)
*   **Theme:** Material 3 Custom Dark Theme

## 📂 Proje Yapısı

```text
lib/
 ├── core/
 │    ├── theme/      # Renk paleti ve tema tanımları
 │    └── utils/      # Doğrulayıcılar ve yardımcı fonksiyonlar
 ├── presentation/
 │    ├── screens/    # Ana giriş ekranı
 │    └── widgets/    # Özel tasarım bileşenleri (GlassContainer, GlowCircle vb.)
 └── main.dart        # Uygulama giriş noktası
