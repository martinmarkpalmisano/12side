# Outside — social outdoor pilot

A mobile-first static web prototype. No build step. Uses Leaflet and OpenStreetMap tiles via internet connection. Sample data is fictional; map coordinates are approximate and not safety guidance. Posts, photos, likes, comments, group memberships and profile are stored in the current browser using localStorage. They are NOT shared across devices or users. No real-time weather, authentication, messaging or live location tracking.

## Publish on GitHub Pages
1. Create a public repository named `outside-pilot`.
2. Upload the contents of this folder to the repository root (index.html, style.css, app.js, README.md).
3. Go to Settings > Pages > Build and deployment. Choose Deploy from a branch, main, / (root), and Save.
4. Open the URL GitHub shows in Settings > Pages after deployment.

For local testing, run `python -m http.server 8000` in the folder, then open http://localhost:8000. Internet is required for the map library and tiles. For a public multi-user pilot, add authentication, a shared database, image storage, moderation, and privacy controls before launch.
