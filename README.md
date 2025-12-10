# 📱 Flutter BLoC Demo App

Welcome to this Flutter app that demonstrates two key features:
1. **API Integration** - Fetches and displays data from an external API
2. **Counter App** - A simple counter with increment/decrement functionality

Both features are built using the BLoC pattern for state management.

## 📡 API Screen

This screen demonstrates how to work with remote data in a Flutter app.

### What It Does:
1. Fetches user data from JSONPlaceholder API
2. Shows a loading spinner while data is being fetched
3. Displays the data in a clean, organized card
4. Includes error handling for network issues
5. Has a refresh button to fetch fresh data

### Key Components:
- **UserBloc**: Manages the state of the API data
- **UserRepository**: Handles the actual API calls
- **UserModel**: Defines the structure of the user data
- **ApiScreen**: The UI that displays everything

## 🔢 Counter App

A simple yet powerful demonstration of state management.

### What It Does:
1. Displays a counter with increment/decrement buttons
2. Prevents the counter from going below zero
3. Uses BLoC pattern for state management
4. Maintains clean separation between UI and business logic

### Key Components:
- **CounterBloc**: Manages the counter state
- **CounterEvent**: Defines possible actions (increment/decrement)
- **CounterState**: Represents the current state of the counter
- **SimpleCounterApp**: The UI for the counter

## 🏗️ How It's Built (For Non-Developers)

Think of the app like a restaurant:

- **API (The Kitchen)**: Where the data comes from
- **Repository (The Waiter)**: Goes to the kitchen and brings back your food (data)
- **BLoC (The Chef)**: Decides what to do with the food (data) and how to serve it
- **UI (The Table)**: Where you see everything presented nicely

## 🔄 How to Use the App

1. Open the app
2. Wait a moment while it loads (you'll see a spinning circle)
3. See the user information appear in a nice card
4. Tap the refresh button (🔄) in the top-right to get new data
5. If there's an error, you'll see a message with a "Retry" button

## 🛠️ For Developers

### Project Structure

```
lib/
├── features/
│   └── counterapp/
│       ├── data/               # All about data
│       │   ├── model/          # What the data looks like
│       │   └── repository/     # How we get the data
│       └── presentation/       # What users see
│           ├── bloc/           # The brain of the app
│           └── screens/        # The app screens
└── main.dart                   # Where the app starts
```

### Key Files

1. `main.dart` - The starting point of the app
2. `api_screen.dart` - The main screen you see
3. `user_bloc.dart` - The brain that manages the app's state
4. `user_repository.dart` - Fetches data from the internet
5. `user_model.dart` - Defines what user data looks like

### How to Run

1. Make sure you have Flutter installed
2. Open the project folder
3. Run `flutter pub get` to install packages
4. Run `flutter run` to start the app

## 📱 Features

- **Clean Code**: Easy to understand and maintain
- **Error Handling**: Won't crash if the internet is slow
- **Loading States**: Shows when data is being fetched
- **Refresh**: Get the latest data with one tap

## 🤝 Need Help?

If something's not working or you have questions:
1. Check if your internet is working
2. Make sure all packages are installed
3. If you're still stuck, feel free to ask for help!

## 📝 License

This project is open source and available under the MIT License.

Happy coding! 🚀
