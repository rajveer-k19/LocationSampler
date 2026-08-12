# LocationSampler

LocationSampler is a simple iOS SwiftUI app that demonstrates how to request location permission and display the user's current location.

The app uses `CLLocationManager` through a shared `LocationManager` object. It shows different screens depending on the location permission state:

- A permission request screen before access is granted
- A denied/restricted screen with a link to Settings
- A location display screen with latitude, longitude, and horizontal accuracy

<img src="Screenshots/currentLocation.png" width="300" /> <img src="Screenshots/locationPage.png" width="300" />

## Project Structure

- `LocationSamplerApp.swift` - app entry point and shared `LocationManager`
- `ContentView.swift` - switches between permission and location views
- `LocationManager.swift` - wraps Core Location permission and location updates
- `PermissionRequestView.swift` - asks the user for location access
- `PermissionDeniedView.swift` - explains how to enable permission in Settings
- `LocationDisplayView.swift` - displays the latest location details

## Running the App

1. Open `LocationSampler.xcodeproj` in Xcode.
2. Select an iPhone simulator or a physical iPhone.
3. Build and run the app.
4. Allow location access when prompted.

For the best location behaviour, run the app on a physical device or configure a simulated location in Xcode.

## Notes

The project includes location usage descriptions in the Xcode project settings so iOS can show the location permission prompt.
