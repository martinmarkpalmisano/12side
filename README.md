# 12side

**Find your spot. Find your crew.**

12side is a map-first social platform for kitesurfing, surfing and wing sports. Its purpose is to help riders discover activity at nearby spots, share local conditions and connect with other riders without needing to follow them first.

[Open 12side](https://12side.app/)

<img src="12side-icon.png" alt="12side app icon" width="100">

## Philosophy: no follow, real-world connection

Traditional social networks are largely organized around social graphs: who you follow, who follows you and which accounts receive your attention. 12side takes a different approach. Discovery begins with a physical place, a shared sport and the activity happening there, rather than a list of people to follow.

You do not need to build a network of followers to discover other riders or make your own contribution visible to the community. A rider arriving at an unfamiliar spot can discover local activity and connect with people they have never met. Profiles provide context and a personal history, but following someone is not a prerequisite for discovery or interaction.

Physical presence is central to this philosophy. The sea, the wind, the spot and the shared experience are the starting points for social interaction. Posts help riders understand what is happening at a spot, while planned sessions turn online discovery into opportunities to meet and ride together in the real world.

The ambition is not to maximize time spent looking at a screen, but to make time spent outside more connected and meaningful. Digital interaction is a means to physical connection, not a substitute for it. Posts and planned sessions express reported activity and intentions, not verified physical presence.

## Rider Journey: collect places, not followers

A rider's profile is also a geographic diary. Tap **Spots visited** in your own profile or another rider's profile to explore a worldwide map of their recorded experiences.

12side distinguishes two complementary maps:

| Map | Purpose | Markers |
| --- | --- | --- |
| Map | Discover current community activity at spots | Circles showing distinct riders who posted today |
| Rider Journey | Explore a rider's personal history across the globe | A flag for each distinct spot with a published post |

Flags are collected automatically from existing posts, across all regions and sports. Repeated posts at the same spot do not add another flag. Tap a flag to see the spot name, location, number of posts and sports associated with those posts. The list below the map also lets you locate individual spots.

This is a form of exploration-oriented gamification: the collection grows through shared experiences rather than follower counts.

**Gratification comes from the experiences we accumulate in the physical world, not from digital popularity.**

 A flag is a record of published activity, not GPS-verified physical presence. No additional device location history is collected for this feature. If all posts associated with a spot are deleted, its flag disappears.

## Sessions: from planning to collective memory

**Sessions is no longer just a tool for organizing outings; it also becomes a living memory of local sporting activity.**

Upcoming sessions help riders find opportunities to meet and ride together. Past sessions preserve the history of previously planned outings, allowing riders to discover how active a region has been even when no new sessions are scheduled. This reinforces the place-based philosophy of 12side: a territory is not merely a collection of spots on a map, but a community with a shared history of sporting experiences.

Past sessions show organizers, registered riders, sports, spots and scheduled dates in reverse chronological order. They are records of planned activity, not proof that an outing took place or that registered riders attended. Cancelled sessions are not included.

## Current release: v103 · Clearer iPhone installation instructions

12side has evolved from a browser-only prototype into a shared, authenticated web application backed by Supabase. It is currently a community pilot, not a production-ready public service.

### Features

- **Default region:** riders can save a private account-level region preference in You → Settings. Available regions are grouped by country, with Worldwide as the default. On startup, geolocation takes priority only when a registered spot is within 150 km. The saved region is used when device location is unavailable, not shared, or no registered spots are nearby. This distinguishes the rider's current physical location from their preferred sporting community. The explicit My location button retains the ability to explore the device position on the worldwide map when no spots are nearby. Temporary region selection in the header does not change the saved preference. Preferences are stored in Supabase with owner-only access and follow the account across devices.

- **Active navigation:** the selected bottom navigation tab has a pale green icon background and a bold green label, with an accessible current-page indicator. New session counts remain independent of the selected state. Add spot retains Map as its active parent section.

- **Centered region selector:** a balanced three-column header places geographic selection at the center, with the 12side logo on the left and sharing and notifications on the right. The region menu opens below the centered selector, grouping available regions under alphabetically sorted, noninteractive country headings. Regions remain selectable, with spot counts and a selected-state indicator; Worldwide is a separate option.

- **Reverse geocoding:** selecting or moving a proposed spot pin automatically retrieves country, region and IANA time zone from Geoapify. Region uses state, falling back to county or city. Geographic fields are read-only; incomplete or invalid results prevent submission. Matches more than 500 metres away display a non-blocking warning, with an explicit distance and a request to check country and region when the reference is more than 5 km away. Geoapify determines the geographic context; the rider determines the spot location. The selected pin coordinates are preserved, including at remote beaches and lagoons. New spots are created immediately through an authenticated, validated database function. The selected coordinates are sent to Geoapify; the browser key is origin-restricted and separate from DEV.

- **New sessions indicator:** the Sessions navigation icon displays a green count of upcoming sessions organized by other riders that have not yet been viewed in the selected region (or worldwide). The indicator refreshes on app opening and periodically while open. Viewing the relevant sessions clears their indicator. Seen status is stored locally per account and device, not synchronized across devices. On first use, existing upcoming sessions are considered new.

- **Share 12side:** share the production app link and home-screen installation instructions directly from the header, including before signing in. Native device sharing is available where supported, with options to copy the link or full invitation and view iPhone or Android instructions.

- **Sessions:** plan future outings at compatible spots using the local time zone, join or leave sessions, view participant profiles and cancel sessions you organize. Upcoming sessions are ordered by earliest start; past sessions are ordered newest first, with ten initially displayed and more available on demand. Both sections respect the region, Worldwide and My sessions filters. Past sessions are read-only in the interface and do not count toward the new sessions badge. No history expiry is imposed.
- **Notifications:** an in-app inbox for likes and comments on your posts and for riders joining sessions you organize, with unread counts and direct navigation to the relevant post or session. Session join notifications are removed if the participant leaves or the session is cancelled. Notifications are checked periodically while the app is open; they are not device push notifications.
- **Rider profiles:** personal and other riders' profiles show their post history, biography and activity statistics without requiring a follow relationship.
- **Rider Journey:** tap Spots visited to open a worldwide personal flag map, with one flag per distinct spot represented in the rider's existing posts.

- **Map-first experience:** the map opens by default after login.
- **Map-first posting:** select a spot on the map and tap **Create post here** to open the existing post form with that spot preselected and fixed. Only compatible sports are offered; the active map sport filter is preselected when compatible. After publishing, the app returns to the selected spot.
- **Global post catalogue:** the standard Post tab refreshes approved spots and sport associations when opened, offering compatible spots grouped by region independently of the current map region.
- **Daily activity:** each spot displays the number of distinct riders who posted there today, using the spot's local time zone. Active spots have green markers with a subtle halo. Inactive spots remain visible with a smaller grey zero marker. These counts are reports, not verified live presence.
- **Spot history:** select a spot to see today's posts and previous posts; other map markers are temporarily hidden. Tapping a marker automatically scrolls to the spot activity section, placing its name and post composer button below the sticky header. Reduced-motion preferences are respected; automatic data refreshes do not trigger scrolling.
- **Geographic discovery:** on startup, optional device geolocation selects the nearest supported region within 150 km or falls back to the saved default region. The explicit My location button centres the worldwide map on the user's position when no registered spots are nearby. Manual region selection remains available. The app does not persist device coordinates in Supabase.
- **Sport filters:** Kitesurfing, Surfing and Wing; spot compatibility is controlled centrally in the database and enforced for new posts.
- **Beach:** the community feed, a digital meeting place for riders, identified by a stylized beach umbrella icon. Authenticated users can share messages, optional photographs and wind speed in knots, like posts and comment.
- **Accounts:** email/password registration, email confirmation, sign-in, password recovery, automatic profile creation and session renewal handling.
- **Community spot mapping:** authenticated riders create a spot by entering its name, selecting compatible sports and picking coordinates. Geographic metadata is derived automatically. Creation atomically registers the spot and its sport associations, then opens the post composer with the spot preselected. Posting is optional.
- **Spot quality controls:** no prior administrator approval for new spots. The database blocks creation within 10 metres of an existing spot, requires confirmation within 500 metres and limits creation to five spots per account per rolling 24 hours. Creator attribution and historical submissions are preserved. Geographic API results are checked in the frontend, not independently verified by the server. New spots become available to other riders on their next catalogue refresh.
- **Mobile home-screen shortcut:** branded iPhone icon and mobile-first interface. An update notice is shown when a newer frontend version is detected. v39 promotes the progressive startup and animated updater tested in the separate 12side-dev environment (v35–v38). The map renders after the profile and spot catalogue are loaded, before activity and photo signing complete. Unknown activity counts display an ellipsis. Bounded waits and diagnostic retry controls reduce indefinite loading. The ocean updater checks versioned assets and navigates to the new version without persisting an overlay across startup; manual reopen instructions are available if navigation stalls. The You tab displays the version. Production uses its original Supabase configuration and icons. Production data-volume validation remains pending. Rollback reference: backup/v33.

## Getting started

Open the [live application](https://12side.app/), create an account, confirm your email and sign in.

On iPhone, open the link in Safari, tap Share, then Add to Home Screen. On Android, open in Chrome and use the browser menu to add the site to the home screen (the exact wording depends on the browser). No app-store download is required. Internet access is required.

## Publishing from the map

Post timestamps are assigned by the database at publication (`created_at`) and displayed in the spot's local time zone. The composer no longer asks for a session time. Daily activity and post timestamps use the same publication date; existing historical session-time values are retained in the database but no longer displayed.

1. Open Map and select a spot.
2. Tap **Create post here**, above today's activity.
3. Select a compatible sport (already preselected when possible), add a message and optionally a photo and wind speed.
4. Tap **Publish** to return to the spot on the map, or **Back to spot** to leave the form.

For example, El faro is configured for Surfing only, so opening the composer from that spot automatically selects Surfing. The regular Post tab remains available for publishing at other locations.

## Geographic coverage

Initial catalogue: 11 spots across two regions. The catalogue grows dynamically as community submissions are approved.

| Region | Initial spots |
| --- | --- |
| Canary Islands, Spain | Playa de Vargas, Pozo Izquierdo, Playa del Inglés, Las Canteras |
| Apulia, Italy | Torre Canne, Lido Tavernese, Il Capitolo, Apani, Lendinuso, Porto Cesareo, Lizzano |

Torre Canne is configured as Wing only. Other initial spots are provisionally associated with all three sports, pending local verification. Spot coordinates and sport compatibility are community information, not safety advice or confirmation of legal access.

## Architecture

| Layer | Technology |
| --- | --- |
| Frontend | HTML, CSS, vanilla JavaScript |
| Hosting | GitHub Pages |
| Mapping | Leaflet 1.9.4 and OpenStreetMap |
| Reverse geocoding | Geoapify, separate origin-restricted browser keys for DEV and PROD |
| Authentication | Supabase Auth |
| Database | Supabase PostgreSQL |
| Images | Supabase Storage, private `post-images` bucket |
| Access control | PostgreSQL Row Level Security and storage policies |

The browser uses the Supabase project URL and publishable key. Never expose database passwords, secret keys or service-role credentials in frontend code. Authenticated users can read community content; writes to profiles, posts, comments and likes are restricted by ownership policies. Spot submissions are private to their author and administrators until approved. Image access uses temporary signed URLs; uploads are compressed client-side and stored in per-user folders.

### Data model

| Table | Purpose |
| --- | --- |
| `auth.users` | Authentication identities and private account information |
| `public.profiles` | Community profiles linked to Auth UUIDs |
| `public.sports` | Supported sport catalogue |
| `public.spots` | Approved geographic spots, coordinates and time zones |
| `public.spot_sports` | Many-to-many spot/sport compatibility |
| `public.posts` | Session reports, author, spot, sport, optional photo path and wind speed |
| `public.comments` | Post comments |
| `public.likes` | User/post likes |
| `public.spot_submissions` | Proposed spots and moderation status |
| `public.notifications` | Recipient-only notifications for likes, comments and session participation |
| `public.sessions` | Planned future outings |
| `public.session_participants` | Rider participation in planned sessions |

A database trigger creates a profile when an Auth user is registered. A composite foreign key on posts enforces spot/sport compatibility for new entries. The approval function inserts the approved spot and its sport associations and updates the submission status in one transaction.

### Repository structure

- `index.html`: application shell, dependencies, navigation, icon references and version checker
- `community.js`: active application logic, Supabase integration, mapping and community features
- `style.css`: mobile-first styling
- `12side-icon.png`: branded home-screen icon and favicon
- `app.js`: legacy browser-only prototype, not loaded by the current application

## Development and deployment

No build step is required. GitHub Pages serves the root of the `main` branch. For local frontend testing, run:

```bash
python -m http.server 8000
```

Open `http://localhost:8000`. Internet access is required for Supabase, Leaflet and map tiles. Local testing currently points at the shared backend unless the configuration is changed; use a separate test project for isolated development. Authentication redirects must be explicitly configured for any additional test URL.

When deploying frontend changes, update the version metadata and versioned script/style URLs in `index.html`. The current Supabase schema and policies have been configured through the SQL Editor; the notifications and sessions migrations are tracked in the `supabase/` directory; the original schema is documented in the DEV repository.

## Spot moderation

Review pending submissions in the Supabase SQL Editor:

```sql
SELECT *
FROM public.spot_submissions
WHERE status = 'pending'
ORDER BY created_at DESC;
```

After checking location, duplicates, sport compatibility and local access rules, approve a submission using its UUID:

```sql
SELECT public.approve_spot_submission('SUBMISSION_UUID');
```

This function is restricted from public and authenticated client roles. Approval should be performed by an authorized database administrator. Rejection can be recorded by setting the pending submission's status to `rejected` and `reviewed_at` to `now()`. Proximity warnings are currently client-side guidance, not a database-level duplicate guarantee.

## Pilot limitations and roadmap

- No verified live presence, weather forecasts, direct messaging or push notifications yet.
- Data is refreshed on demand and at selected lifecycle events; real-time synchronization is not implemented.
- Full spot history is currently fetched by the client; scalable pagination and geographic queries are future work.
- Further end-to-end testing is needed, particularly session recovery, multi-device behaviour, spot submission/approval and the new map-first posting flow on mobile devices.
- Production readiness requires stronger moderation, abuse prevention, privacy documentation, account deletion workflows, and reliable email delivery.

12side is a community discovery tool. Always assess actual weather, sea conditions, local restrictions and your own ability before entering the water.

## Development and release workflow

Test changes in the separate [12side-dev repository](https://github.com/martinmarkpalmisano/12side-dev) with its isolated Supabase project and test accounts. Validate on iPhone before promoting code, preserving production auth settings, URLs and branding. Never copy DEV credentials into production. Rollback references include `backup/v33` and `backup/v56`, the latter preserving the release immediately before Rider Journey.

## Official domain

12side is available at [https://12side.app/](https://12side.app/), with Cloudflare-managed DNS, GitHub Pages hosting and enforced HTTPS. The production Supabase project and existing rider accounts remain unchanged. Authentication redirects and invitations use the official domain, and the updater resolves local assets relative to the application directory. DEV remains on its independent GitHub Pages address with a separate Supabase project and Geoapify key; invitations from DEV point to the official production site. The previous GitHub Pages production address is retained as a legacy redirect and remains temporarily authorized in Supabase and Geoapify during the transition.

## Google sign-in

Email and password remain available. Google OAuth uses separate Google Cloud clients and Supabase projects for DEV and PROD. New Google riders receive a display name from their Google profile and a unique readable username, with an initial-based avatar. Existing profiles are not overwritten. Production Google sign-in is open to the public after Google branding verification and publication on 11 December 2026. DEV remains in testing. OAuth client secrets are configured in Supabase, never in the frontend. The production callback returns to https://12side.app/.

## Privacy and terms

Public legal pages: [Privacy Policy](https://12side.app/privacy.html) and [Terms of Service](https://12side.app/terms.html), linked from authentication and profile settings. The service is intended for adults aged 18 or over. Account closure is available through in-app deletion once its backend migration is applied; content reports and manual closure requests are handled by email. Production Google sign-in is open to the public; the DEV OAuth client remains in testing. Provider retention and transfer arrangements and the account deletion procedure require ongoing operational review.

## Startup session recovery

If the signed-in rider profile no longer exists or startup detects an unrecoverable authentication session, the app resets the local session and returns to sign-in. Temporary startup errors retain a retry option and offer Back to sign in. The reset targets the environment-specific authentication storage only, without deleting database records. DEV v98 recovery was tested before promotion.

## Share spots and sessions

Riders can share a direct link to a spot or planned session using native device sharing or a copyable invitation. Production links use `https://12side.app/?spot=ID` or `https://12side.app/?session=UUID`; DEV uses its own origin and data. Shared destinations are recovered after authentication within the same browser tab using temporary session storage (up to 24 hours). Opening a confirmation email in a separate tab may require reopening the original invitation. Community content remains authenticated-only. Shared sessions can be viewed, joined or left according to existing permissions, and cancelled sessions show an unavailable message. Link preview metadata is not dynamically generated. Sharing helps riders bring real-world communities together rather than simply distributing an app homepage.

The Share 12side dialog and copied invitation explain the optional View More (or More) step in the iPhone browser sharing menu before selecting Add to Home Screen.

## Installation help from You

The rider's own You profile includes a centred, underlined **How to install 12side** link, separated from Settings. It opens the same iPhone and Android home-screen installation instructions as Share 12side, without invitation controls. The instructions are available on demand; there is no automatic installation prompt. Promoted from DEV v106 in PROD v107.

## Self-service account deletion

PROD v109 promotes the DEV v108 implementation after the DEV account deletion test. Run `supabase/11_account_deletion.sql` in the production Supabase SQL Editor to enable it. Riders can permanently delete their own account via You → Settings → Delete my account, confirming by entering DELETE. The app checks the caller's active Auth session, removes their photos and orphaned uploads via the Storage API, then deletes the Auth user; database foreign keys cascade associated personal activity. Community spot records remain with attribution removed. The migration itself does not delete any accounts. A partial failure during photo removal may require a retry or manual support; deleting a missing account or another rider is not supported. No DEV credentials or URLs are promoted.

## Feedback & support

PROD v111 promotes DEV v110. Run `supabase/12_support_requests.sql` in the production Supabase SQL Editor to activate the inbox. Signed-in riders can use the question-mark icon in You to send private Feedback or Support messages (3–2000 characters; 5 per hour and 20 per day). The authenticated account ID and timestamp are assigned server-side; unchanged retries reuse the same request UUID. Riders cannot read or modify the inbox. Administrators can review `public.support_requests` and set status to new, reviewed or resolved. Look up user_id in Authentication → Users for follow-up if necessary. No email is duplicated, no automated email notification or in-app reply thread is implemented, and account deletion cascades to associated requests.
