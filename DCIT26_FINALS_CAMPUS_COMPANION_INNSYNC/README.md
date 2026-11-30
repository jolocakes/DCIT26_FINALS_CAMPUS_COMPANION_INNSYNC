# Campus Companion: Connected Campus Hub

**DCIT 26 - Application Development and Emerging Technologies**  
**Finals Practical Laboratory Examination**

## Group name

INNSYNC

## GitHub repository

https://github.com/jolocakes/DCIT26_FINALS_CAMPUS_COMPANION_INNSYNC

## Overview

Campus Companion is a connected campus application with these features:

- Home, Profile and About screens
- A navigation Drawer for Home and About
- Stack navigation from Home to Profile
- A scrollable list of campus resources
- A resource detail screen that receives the selected resource data
- A community profile retrieved from `https://randomuser.me/api`
- Loading, success, refresh and error/retry states
- Git and GitHub version-control history

## Setup and run

Requirements:

- Dart and Flutter
- VS Code
- An Android emulator or physical Android device
- Internet access for the Random User API

Open the project in VS Code or Android Studio, then run:

```bash
flutter pub get
flutter run
```

To run the automated tests:

```bash
flutter test
```

## Group roster

Assign a specific coding responsibility to every group member.

| No. | Member name         | Student number | Assigned feature/task                       |
| --- | ------------------- | -------------- | ------------------------------------------- |
| 1   | PUSO DIMARANAN      | 202402765      | Project setup and README                    |
| 2   | JUSTINE KHEAN DIGNO | 202200347      | Home, Profile and About navigation          |
| 3   | PUSO DIMARANAN      | 202402765      | Campus resource list and detail screen      |
| 4   | JUSTINE KHEAN DIGNO | 202200347      | Random User API request and JSON parsing    |
| 5   | RUZELLE PEJI        | 202401636      | Profile loading, refresh and error handling |
| 6   | RUZELLE PEJI        | 202401636      | Profile detail view                         |
| 7   | JOHN LOUISE CRUZADA | 202400010      | Git and GitHub commits                      |
| 8   | JOHN LOUISE CRUZADA | 202400010      | Automated tests and evidence                |

## Application requirements

### Navigation

- Home, Profile and About are separate screens.
- The navigation Drawer opens and navigates to Home and About.
- Home opens Profile using `Navigator.push`.
- The app-bar back control or `Navigator.pop` returns to the previous screen.

### Campus resources

- The Home screen displays at least three campus resources.
- Each resource has a unique resource ID, title, description and rating.
- The resource collection is displayed in a scrollable list.
- Selecting a resource opens a detail screen and passes the selected resource data.
- The detail screen displays the selected resource ID, title, description and rating.

### Community profile

- The application retrieves profile data from `https://randomuser.me/api`.
- The HTTP request uses Dart asynchronous code with `async` and `await`.
- JSON response data is parsed and used to display a profile image and full name.
- Refresh retrieves another generated profile.
- Selecting the profile image or profile card opens a detail view.
- The detail view shows email, phone, city/country, username and UUID.
- Loading, unsuccessful HTTP responses, invalid or empty data, network errors and retry behavior are handled.
- Password, salt and hash fields are not displayed or stored.

## Git and GitHub

- The project is tracked using Git.
- The development history includes meaningful commits for the project structure and completed application features.
- The project is published to GitHub using the repository URL above.
- The GitHub repository is used to verify the latest commit and project files.
