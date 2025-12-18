# 🧰 Toolkit — Weather App Build Log & AI Prompts

This document captures the **entire reasoning process, prompts, troubleshooting steps, and decisions** used while building the Flutter Weather App from scratch.

It is intentionally written like a **conversation between developer and AI**, showing how problems were identified and solved.

---

## 🟢 Phase 1: Project Initialization

**Prompt:**

> I want to build a weather app using Flutter. I currently have nothing. Where and how should I start?

**Outcome:**

* Installed Flutter SDK
* Verified setup using `flutter doctor`
* Identified missing Android SDK and fixed environment
* Created a new Flutter project using `flutter create weather_app`

---

## 🟡 Phase 2: Project Structure & API Setup

**Prompt:**

> Flutter is installed. How should I proceed now with the project from the project folder to the contents?

**Actions Taken:**

* Organized code into `models`, `services`, and `screens`
* Created `WeatherService` for API logic
* Created `Weather` model for JSON parsing

---

**Prompt:**

> Give me accurate instructions on how to get an API key because I don’t have one.

**Outcome:**

* Registered on OpenWeather
* Generated API key
* Integrated API key into `weather_service.dart`
* Verified successful API response

---

## 🔴 Phase 3: Debugging & UI Issues

**Prompt:**

> The app runs but only shows “Starting Weather App”. It’s not rendering UI elements.

**Diagnosis:**

* UI logic was correct
* App was rendering a placeholder screen instead of the real UI

---

**Critical Discovery:**

* Two `WeatherHome` classes existed
* One in `main.dart`
* One in `screens/weather_home.dart`

Flutter resolved the **local class first**, shadowing the real screen.

---

**Fix Applied:**

* Removed duplicate `WeatherHome` from `main.dart`
* Ensured `home: WeatherHome()` points to the screen file
* Restarted app (not hot reload)

✅ UI rendered correctly

---

## 🟢 Phase 4: Feature Hardening

**Prompt:**

> The API works and the app opens successfully. How do I continue?

**Improvements Added:**

* Empty input validation
* Button disabled while loading
* Clear error messages for invalid city / network issues
* Debug logging using `debugPrint`

---

## 🟣 Phase 5: UI Polish

**Prompt:**

> Everything works correctly. What’s next?

**Enhancements:**

* Added weather icons from OpenWeather
* Improved typography and spacing
* Applied Material 3 theme

---

## 🧠 Debugging Checklist (Reusable)

Before asking AI to debug, verify that:

* Widget is connected in `main.dart`
* No duplicate class names exist
* API key is valid and active
* Input is validated before API call
* `setState` is used correctly
* App is restarted after structural changes

---

## 🎯 Why This Toolkit Exists

This file demonstrates:

* Thought process over copy-paste coding
* Real debugging scenarios
* Proper use of AI as a development assistant

It is designed to be reused for future Flutter projects.

---

