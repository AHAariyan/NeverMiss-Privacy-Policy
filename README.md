# Never Miss · privacy policy

Public privacy policy for the Never Miss Android app (`com.matrabhed.nevermiss`), served by GitHub Pages:
**https://ahaariyan.github.io/NeverMiss-Privacy-Policy/**

Use that URL in:
- Play Console -> App content -> Privacy policy
- the notification-access (NotificationListenerService) and foreground-service declarations
- Data safety answers, which must match this page

The page is written from the app's code (manifest permissions, `core/analytics/Events.kt`, `CrashReporter` calls,
Room retention constants, backup rules) at commit 5ac6c04, not from intentions. Update it before any change to how
the app handles data ships.

Rename the app: `./rename.sh "New Name"` (reads the current name from the `app-name` meta tag in `index.html`).
