# 🌦️ Flutter Weather App

A clean, beginner-to-intermediate Flutter application that fetches **real-time weather data** from the OpenWeather API. This project was built step-by-step with a strong focus on **learning, debugging, and proper Flutter structure**, not just making something that works.

---

## ✨ Features

* 🌍 Search weather by city name
* 🌡️ Displays temperature in Celsius
* ☁️ Shows weather description and icon
* ⏳ Loading indicator while fetching data
* ❌ User-friendly error handling (empty input, invalid city, network issues)
* 🧱 Clean separation of concerns (UI, services, models)

---

## 🛠️ Tech Stack

* **Flutter** (Stable)
* **Dart**
* **OpenWeather REST API**
* Material 3 UI

---

## 📂 Project Structure

```
lib/
├── models/
│   └── weather_model.dart
├── services/
│   └── weather_service.dart
├── screens/
│   └── weather_home.dart
├── main.dart
```

---

## 🚀 Getting Started

Follow these steps to run the project locally.

### 1️⃣ Clone the Repository

```bash
git clone https://github.com/your-username/weather_app.git
cd weather_app
```

---

### 2️⃣ Install Dependencies

```bash
flutter pub get
```

---

### 3️⃣ Add Your API Key

This app uses the **OpenWeather API**.

1. Create a free account at [https://openweathermap.org/](https://openweathermap.org/)
2. Generate an API key
3. Open:

```
lib/services/weather_service.dart
```

4. Replace the placeholder:

```dart
const String apiKey = "YOUR_API_KEY_HERE";
```

⚠️ **Do not commit your real API key to public repositories.**

---

### 4️⃣ Run the App

```bash
flutter run
```

You should now see the Weather App UI with a city input field.

---

## 🧪 Tested Scenarios

* Empty input → shows validation error
* Invalid city → shows error message
* Valid city → shows temperature, description, and icon
* Slow network → loading spinner appears

---

## 📚 What This Project Teaches

* Flutter widget tree fundamentals
* State management with `setState`
* REST API integration using `http`
* Error handling with `try/catch`
* Debugging common Flutter issues
* Project organization best practices

---

## 🧭 Future Improvements

* Save last searched city (local storage)
* 5-day weather forecast
* Animations and transitions
* MVVM or Provider architecture

---

## 👤 Author

Built as a learning-focused Flutter project.

---

