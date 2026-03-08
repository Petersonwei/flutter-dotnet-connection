# Flutter + ASP.NET Core API Connection Test

This project demonstrates connecting a Flutter app to an ASP.NET Core Web API running locally.

## Project Structure

```
/TestApi/          - ASP.NET Core Web API (ports 5000/5001)
/flutter_app/      - Flutter app (Android, iOS, Windows)
```

## Setup Instructions

### Prerequisites
- .NET SDK 8.0 or later
- Flutter SDK
- Android Studio (for Android emulator) or Visual Studio (for Windows)

---

## Windows Setup

### Step 1: Open Firewall Ports (Required for Android emulator/real devices)

1. Open **Windows Defender Firewall with Advanced Security**
   - Press `Win + R`, type `wf.msc`, press Enter

2. Create inbound rule for HTTP (port 5000):
   - Click **Inbound Rules** → **New Rule...**
   - Select **Port** → Next
   - Select **TCP**, enter **5000** → Next
   - Select **Allow the connection** → Next
   - Check all profiles (Domain, Private, Public) → Next
   - Name: `ASP.NET API HTTP 5000` → Finish

3. Create inbound rule for HTTPS (port 5001):
   - Repeat the same steps with port **5001**
   - Name: `ASP.NET API HTTPS 5001`

### Step 2: Trust the Development Certificate

Open PowerShell or Command Prompt and run:
```bash
dotnet dev-certs https --trust
```

### Step 3: Run the API

```bash
cd TestApi
dotnet run
```

The API will be available at:
- HTTP: http://localhost:5000/test
- HTTPS: https://localhost:5001/test

### Step 4: Test the API

Open a browser and navigate to: `https://localhost:5001/test`

You should see: `Connected`

### Step 5: Run the Flutter App

**Option A: Windows Desktop App**
```bash
cd flutter_app
flutter run -d windows
```

**Option B: Android Emulator**
```bash
cd flutter_app
flutter run -d emulator-5554
```
(The code uses `10.0.2.2` which maps to host's localhost in Android emulator)

**Option C: Real Android Device (same WiFi network)**
1. Find your Windows IP:
   ```bash
   ipconfig
   ```
   Look for `IPv4 Address` (e.g., `192.168.1.100`)

2. Update `flutter_app/lib/main_page.dart` line 27:
   ```dart
   url = "https://YOUR_IP_ADDRESS:5001/test";
   ```

3. Test in mobile browser first: `https://192.168.1.100:5001/test`
   - Accept the certificate warning

4. Run the app:
   ```bash
   flutter run
   ```

---

## macOS Setup

### Step 1: Trust the Development Certificate
```bash
dotnet dev-certs https --trust
```

### Step 2: Run the API
```bash
cd TestApi
dotnet run
```

### Step 3: Run the Flutter App
```bash
cd flutter_app
flutter run
```

---

## Cleanup (After Testing)

### Windows: Remove Firewall Rules
1. Open **Windows Defender Firewall with Advanced Security**
2. Go to **Inbound Rules**
3. Delete the rules you created (`ASP.NET API HTTP 5000`, `ASP.NET API HTTPS 5001`)

### Production Warning
The Flutter app uses a custom certificate callback that accepts all certificates. **DO NOT** use this in production. It's only for local development testing.

```dart
// This bypasses SSL verification - DEV ONLY!
..badCertificateCallback = (X509Certificate cert, String host, int port) => true;
```
