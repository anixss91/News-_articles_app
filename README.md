# Flutter News App 📰

A modern Flutter news application that fetches and displays the latest news articles from various categories using NewsAPI.org.

## Features ✨

- 📱 Browse news articles by category
- 🔍 Search for specific news topics
- 🌐 Real-time news updates from 80,000+ sources
- 📖 Clean and intuitive user interface
- 🔄 Pull to refresh functionality
- 💾 Efficient data caching

## Screenshots 📸

![Article Sample 1](screenshots/article_1.png)
![Article Sample 2](screenshots/article_2.png)

## Tech Stack 🛠️

- **Framework:** Flutter
- **Language:** Dart
- **HTTP Client:** http package
- **API:** NewsAPI.org
- **State Management:** (GetX)

## Prerequisites 📋

Before you begin, ensure you have the following installed:
  cupertino_icons: ^1.0.8
  get: ^4.7.3
  http: ^1.6.0
  webview_flutter: ^4.2.0
  shimmer: ^3.0.0

## Installation 🚀

1. **Clone the repository**
   ```bash
   git clone https://github.com/anixss91/News-_articles_app.git
   cd News-_articles_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Get your API Key**
   - Visit [NewsAPI.org](https://newsapi.org/)
   - Sign up for a free account
   - Copy your API key from the dashboard

4. **Configure API Key**
   - Open `lib/services/news_api_service.dart`
   - Replace `YOUR_API_KEY_HERE` with your actual API key:
   ```dart
   static const String apiKey = 'your_actual_api_key_here';
   ```

5. **Run the app**
   ```bash
   flutter run
   ```

## Project Structure 📁

```
lib/
├── models/
│   └── article_model.dart      # Article data model
├── services/
│   └── news_api_service.dart   # API service layer
├── screens/
│   ├── home_screen.dart        # Main screen
│   └── article_detail.dart     # Article details
├── widgets/
│   └── article_card.dart       # Reusable article card
└── main.dart                   # App entry point
```

## Available Categories 📂

The app supports the following news categories:
- Business
- Entertainment
- General
- Health
- Science
- Sports
- Technology

## API Usage 🌐

**Fetch Top Headlines:**
```dart
NewsApiService.fetchNews('technology');
```

**NewsAPI.org Endpoints:**
- Top Headlines: `/v2/top-headlines`
- Everything: `/v2/everything`
- Sources: `/v2/sources`

## Dependencies 📦

Add these to your `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter
  http: ^1.1.0
  # Add other dependencies as needed
```

## API Limitations ⚠️

**Free Tier:**
- 100 requests per day
- Only works on localhost in development
- Limited to articles from the last month

**Paid Tiers:**
- Higher request limits
- Production use allowed
- Full article archive access

## Troubleshooting 🔧

**404 Error:**
- Verify your API endpoint URL is correct
- Check that you're using `newsapi.org` not `.com`

**401 Error:**
- Confirm your API key is valid and activated
- Make sure you haven't exceeded your daily limit

**Type Error:**
- Ensure your Article model matches the API response structure
- Check that `data['articles']` is a List

## Contributing 🤝

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License 📄

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Acknowledgments 🙏

- [NewsAPI.org](https://newsapi.org/) for providing the news data
- Flutter community for amazing packages and support

## Contact 📧

Anis Ziar - [LinkedIn](https://www.linkedin.com/in/anis-ziar-228bb3335/)

Project Link: [https://github.com/anixss91/News-_articles_app](https://github.com/anixss91/News-_articles_app)

---

Made with ❤️ using Flutter
