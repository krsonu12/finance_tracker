#!/bin/bash

echo "🚀 Starting Finance Tracker App..."
echo "📱 Installing dependencies..."
flutter pub get

echo "🔧 Generating code..."
flutter packages pub run build_runner build

echo "🧪 Running tests..."
flutter test test/domain/ test/data/

echo "📱 Starting the app..."
flutter run 