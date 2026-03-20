# 📱 Flutter Todo List App (REST API Based)

---

## 👥 Group Members

* **Muhammad Umar Farooq (22K-4218)**
* **Mustafa Shahzad (22K-4166)**
* **SM Abu Bakar Burhan (22K-4184)**

---

## 📌 Overview

This project is a **Flutter-based Todo List Application** developed to demonstrate best practices for **fetching and sending data over the internet using REST APIs and JSON**.

The app communicates with a mock backend and implements real-world features like pagination, lazy loading, input validation, and responsive UI using Material Design.

---

## 🎯 Learning Outcomes

* Integration of REST APIs in Flutter using `http` package
* Manual JSON serialization and deserialization
* Implementation of pagination and lazy loading
* Handling user input validation and errors
* Designing responsive UI with Material components

---

## 🌐 API Details

* **Base URL:** https://apimocker.com/todos
* **Type:** Mock REST API
* **Data Format:** JSON

> ⚠️ Note: This API does not persist data permanently. Newly added or updated todos are handled locally in the app.

---

## ✨ Features

### 📥 1. Fetch Todos (Pagination)

* Loads todos from server in pages (maximum 10 items per request)
* Implements **lazy loading** using `ScrollController`

### ➕ 2. Add Todo

* Users can add a todo with:

  * Title (required)
  * Description (required)
* Input validation ensures no empty fields
* Newly added todos appear at the **top of the list**

### ✅ 3. Mark as Done / Undo

* Toggle completion using a checkbox
* Updates UI instantly and sends update request to API

### 🔄 4. Pull to Refresh

* Refresh the list by pulling down
* Reloads data from page 1

### ⏳ 5. Loaders

* Displays loading indicators:

  * While fetching data
  * During pagination
  * (Optional) while posting data

---

## 🧱 Project Structure

```
lib/
 ├── main.dart              # UI and app logic
 ├── models/
 │     └── todo.dart        # Data model & JSON serialization
 ├── services/
 │     └── api_service.dart # API handling (GET, POST, PUT)
```

---

## 🔧 Technologies Used

* Flutter (Dart)
* REST APIs
* JSON
* HTTP package (only dependency used)

---

## 🧠 Key Implementation Details

### 🔹 Manual JSON Serialization

* Implemented using `fromJson()` and `toJson()` methods
* No external libraries like `build_runner` used

### 🔹 Pagination

* Controlled using `page` variable and API query parameters
* Ensures each request fetches **maximum 10 items**

### 🔹 State Management

* Managed using `setState()`
* Keeps UI responsive and updates dynamically

### 🔹 Error Handling

* Try-catch blocks used for API calls
* User-friendly messages displayed via `SnackBar`

### 🔹 Mock API Handling

* Since API does not persist data:

  * Added todos are stored locally
  * UI state is updated manually after API calls

---

## ⚠️ Limitations

* Backend is a mock service → no real data persistence
* Update and add operations may not reflect after refresh

---

## 🚀 How to Run

1. Clone the repository
2. Open project in Flutter environment
3. Run the following command:

```
flutter pub get
flutter run
```

---

## 🎓 Conclusion

This project demonstrates a complete workflow of integrating Flutter applications with REST APIs, handling real-world scenarios like pagination, error handling, and UI responsiveness while following clean architecture principles.

---

## 💡 Future Improvements

* Integrate real backend (Node.js / Spring Boot)
* Add authentication
* Implement state management (Provider / Riverpod)
* Improve UI with animations

---
