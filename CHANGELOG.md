# Changelog

All notable changes to instaCache are documented here.
The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/)
and this project adheres to [Semantic Versioning](https://semver.org/).

## [2.14.3] - 2026-12-21

The changes meant for 2.14.2, whose tag exists but whose release was never
published: its Windows test failed on a race after video had passed.

### Fixed
- **Videos play in the Windows build.** Every Instagram video showed "Sorry,
  we're having trouble playing this video": Qt's own Windows build of its
  web engine carries no H.264, and Instagram's video is all H.264. The
  Windows archive now carries a Qt WebEngine built from Qt's source with
  the H.264 and AAC codecs. Linux was never affected: distributions build
  the engine with them.
- The uninstaller no longer fails when a process exits while it is closing
  instaCache.

### Changed
- **The Windows build runs the newest engine**: Qt 6.12.1 and Qt
  WebEngine 6.140.1, on Chromium 140, in place of Qt 6.8, whose engine
  carries known Chromium security flaws. The engine is rebuilt every week
  against the newest Qt release, so its security fixes reach Windows
  without waiting for a hand-made update. On Linux the engine is the
  distribution's, updated with the system, as before.

## [2.14.1] - 2026-12-20

### Fixed
- **A touch screen works.** On a Surface or any touch screen, a finger
  pressed nothing in the window — not Instagram's buttons, not the page —
  and a tap could even go forward a page: the handler for the mouse's back
  and forward buttons covered the whole window and took every touch. It now
  listens to a mouse only, and a finger or a pen reaches the page and
  instaCache's own buttons.
- `install.ps1` runs under Windows' default execution policy.

### Known issue
- **Videos do not play in the Windows build yet** ("Sorry, we're having
  trouble playing this video"). Qt's own Windows build, which the archive
  carries, has no H.264, and every Instagram video is H.264. A Qt WebEngine
  built with the codecs is being made for the Windows archive and will come
  in the next update, which instaCache installs by itself. Linux is not
  affected.

## [2.14.0] - 2026-11-10

### Added
- **instaCache runs on Windows** 10 (1803 or later) and 11, 64-bit. One
  PowerShell command installs it for your user, without administrator
  rights: `irm https://raw.githubusercontent.com/LightZirconite/instaCache/main/get.ps1 | iex`.
  Or unpack the `.zip` from the release and double-click `install.cmd`. It
  lands in the Start menu and in Settings › Apps, and everything that makes
  it a messenger on Linux works there too:
  - notifications from the tray icon, the latest one at a time, opening the
    conversation when clicked, with Windows' own sound and Focus assist;
  - calls ringing with the sound scheme's call sound, which stops when the
    call is answered or the window opened;
  - the unread count as a red badge on the task bar button;
  - start at login, in the background, which Task Manager's Startup tab can
    switch off and instaCache believes;
  - one window per profile, a second launch going to the first;
  - `instacache:` links from the browser;
  - updates that install by themselves and take over at the next restart,
    even with the old files still in use;
  - sites added with `--add-site` as Start menu shortcuts with their own
    icon and their own task bar button, XCache included.

  The Windows download carries its own Qt and Qt WebEngine, about 100 MB,
  because Windows has no system Qt to share.

## [2.13.0] - 2026-11-08

### Added
- **Halos of colour behind the feed**: soft light in Instagram's colours
  drifting in from the edges of the window, different for each kind of page
  — feed, Reels, messages, Explore, a profile — and fading from one set to
  the next as you move between them. They move by the compositor alone, let
  every click through, and stay still for whoever asked their desktop for
  less motion.

## [2.12.1] - 2026-11-08

### Fixed
- **The background is dark again.** 2.12.0 could paint Instagram's
  background bright red. The colours are back to 2.11's — a deep tint for
  each kind of page, fading towards the colour of the post in view — and no
  colour brighter than a deep shade can reach the page any more.
- **The title bar is one with the page**: it takes the page's own background
  colour, fading as the page changes, so the window and Instagram meet
  without a seam.
- **"Autres applications Meta" is hidden**, even where Instagram writes its
  label with non-breaking spaces, which 2.12.0 compared character for
  character and missed. Every label the mods look for is now compared the
  same tolerant way.

## [2.12.0] - 2026-11-08

### Added
- **The volume of videos is yours, and remembered**: `+` and `-` set it,
  shown for a moment at the top, and every video after — in this session and
  the next — starts there.
- **Right-click a picture or a video to repost it**, with a sign where you
  clicked. It replaces Shift+double-click. With `context_menu` on, the
  right-click stays the engine's menu.
- **`O` turns a video sideways, full screen**, for a clip filmed that way;
  `O` again turns it the other way, a third time — or Escape, or a click —
  puts it back. Nothing is sent to Instagram.
- **The mouse wheel over an open story** goes to the next story, or back,
  one story for one turn of the wheel.
- **The window's own title bar**, in the app's colours, instead of the
  desktop's frame: the title, minimize, maximize and close, dragging and
  double-clicking, and the edges to resize by (`own_title_bar`).
- **Shortcuts and tips**: a card listing every shortcut and gesture, from
  `F1`, the tray menu, or the small `?` in the bottom corner.
- **More motion in the window**: a page laid over Instagram sinks away when
  it closes, the pills grow into place, the splash comes forward as it goes.
  Transform and opacity only.
- **A larger cache** (`http_cache_size_mb`, 1 GB), so Instagram's scripts
  survive an evening of video and the next start fetches less. Link
  addresses are looked up in advance, as every Chrome does.

### Changed
- **Videos start at 75 % instead of 40 %.** A config still holding the old
  default is moved to the new one.
- **Instagram's colours are more present**: brighter tints, and a slow
  drift between them while the page is at rest. Withdrawn in 2.12.1.

### Fixed
- **The tray's Mods menu works on KDE**: it was exported as an empty
  sub-menu. The mods are now in the main menu, under a header, and switching
  one applies it at once by loading Instagram again.
- **Space glides to the next reel again** instead of jumping to it: Qt
  WebEngine turns off Chromium's smooth scrolling, so the move is now eased
  by the mod itself.
- **"Also from Meta" is hidden wherever it appears**, not only its first copy
  in the page.
- **Escape and F11 bring a page's full screen back properly**, rather than
  leaving the page believing it was still full screen.

## [2.11.0] - 2026-11-08

### Added
- **A login page to match**: the splash's glow behind it and the sign-in card
  as frosted glass. Colours only; the form is Instagram's, untouched.

### Changed
- **instaCache tells Instagram the truth about its browser.** The user agent
  is Chrome on Linux at the engine's real version (`user_agent` is now
  `auto`; a config still holding the old fixed `Chrome/140` is moved to it),
  and the browser now sends your language, as every browser does — Qt
  WebEngine sent none. A browser that contradicts itself is what an account's
  risk checks look for.
- **Space, Space likes a reel and stays on it**; one Space still goes to the
  next. It used to like the reel and skip it as well.
- **Likes, reposts and saves from the shortcuts happen at most once every
  0.8 s**, so a bouncing key can never send a burst.

### Fixed
- **Videos arrive with sound again.** The mod switched itself off when
  Instagram muted a new video just after a click, and it looked for the
  speaker too far from the video on logged-in pages.
- **A double-click likes without pausing the reel.**

## [2.10.1] - 2026-11-08

### Fixed
- **"Also from Meta" is hidden in French too**, where Instagram calls it
  "Autres applications Meta".
- **The mouse wheel scrolls the row of stories** at the top of the feed, where
  Instagram's arrow only moved it every other click.
- **`S` takes a saved post back out of your favourites**, as the phone's
  button does, instead of doing nothing.

## [2.10.0] - 2026-11-08

### Added
- **Shortcuts, the phone's gestures on the page** (the `shortcuts` mod):
  double-click a picture or a video to like it, with a heart, and
  Shift+double-click to repost it. Space still goes to the next reel, and
  Space twice likes the reel you were watching without skipping one; Enter
  twice likes too. `L` like, `R` repost, `M` sound, `C` comments, `S` save.
  Nothing happens while you type.
- **A click pauses a story**, and another plays it again, instead of aiming
  for the small button at the top.
- **Colours that follow the post** (`ambient_colors`): the background takes on
  the colour of the picture or video in view, eased in. Each kind of page —
  feed, Reels, messages, Explore, a profile — has its own tint, and the scroll
  bars, the chat's included, are thin.
- **"Also from Meta" is hidden** from the side bar (`hide_also_from_meta`).
- **Notifications go once everything is read**, in the window, on the phone
  or by answering. A call's notification stays.
- **Open Instagram from your browser in instaCache**: `instacache:` links open
  a page in the app, and `extras/open-in-instacache.user.js` puts an *Open in
  instaCache* button on instagram.com.
- **A window opened again settles into place** with a short zoom.
- The tray's Mods menu switches every mod.

### Changed
- **Videos with sound press Instagram's own speaker button**, so its icon says
  the sound is on and every video after the first starts with sound too.
- **A link opened outside brings the browser to the front** on Qt 6.5 and
  later, instead of opening behind instaCache's window.

### Fixed
- **Reels: the speaker button paused the video**, and a click drew a white
  outline round the reel. The press effect of the animations mod caused both;
  it is gone.
- **Reels no longer stutter as the next one comes in** because of the colours
  mod, which now reads a colour once per picture or video.
- A page can no longer have a local file opened by asking for it in a new
  window.

## [2.9.0] - 2026-11-08

### Added
- **Mods, built in.** Small changes to Instagram's page itself, run before
  Instagram's own code, each switched in the tray's new Mods menu:
  - **Videos with sound.** Videos start unmuted at a set volume
    (`video_volume`, 40 by default) instead of waiting for Instagram's
    speaker button. Muting one by hand stops it until the next load; a call
    is never touched.
  - **Instagram's colours.** Its dark theme is tinted plum instead of black.
  - **Animations.** Dialogs and pictures fade in, buttons give under a click.
    Nothing moves where the desktop asks for reduced motion.
- **A splash while the first page loads**: instaCache's mark over a glow in
  Instagram's colours, instead of a black window. A page opened over
  Instagram now rises into place.

### Changed
- **A new icon of instaCache's own**: a lens cut by a lightning bolt, on
  Instagram's gradient. The old one was Instagram's camera with a bolt added.
- **An outside link goes straight to your browser.** Instagram sends every
  link through Meta's link shim (`l.instagram.com`), which records the click;
  instaCache now reads the real address out of it, drops Meta's tracking
  markers, and opens that — with no empty page left behind in the window.
- **Every install and update brings each site's menu entry and icon up to
  date.** A site added by an older version, such as XCache, kept that
  version's entry for good and could show up in the task bar under
  instaCache's icon.

### Fixed
- **No window at all on Qt 6.4** (Debian 12, Ubuntu 24.04): 2.8.0 used a word
  that Qt 6.4's JavaScript reserves, and the window never appeared.
- **One notification per message.** Instagram's "You have unseen
  notifications." beside the message itself is now dropped or taken off the
  screen once the message arrives, and so is instaCache's own "New message".
- **An unsent message leaves nothing behind**, instead of a notification
  saying it was unsent.

## [2.8.0] - 2026-11-08

### Added
- **Updates you can see.** Opening the window while an update waits on disk
  shows a card — the new version, a five-second count, Restart now or Not
  now — and restarts into it, back on the same page. The first start of the
  new version says "Updated to instaCache …", and one that took over quietly
  in the background says so in a notification.
- **A closed window rests.** Ten seconds after it closes, once the page has
  settled, the page is frozen; after 30 minutes it is let go of, which gives
  back the memory its renderer held — measured on a heavy page, 314 MiB down
  to 127 MiB. Opening the window brings it back, reloaded behind the picture
  of how you left it if it had been let go of. Settings:
  `freeze_in_background`, `discard_in_background_after_minutes`.

### Changed
- **Nothing runs while nothing happens.** The window used to ask what had
  happened twelve times a second while closed; it is now told. Measured on
  the main thread of a window closed to the background: 125 wake-ups in ten
  seconds before, 2 now.
- **All notifications share one connection to the desktop.** Each one used
  to open its own and hold a thread until it closed: thirty left on screen
  took the process from 48 threads to 108; it stays at 50 now. The library
  that did it is gone, and with it a way for a hiccup on D-Bus to quit the
  whole application. The binary is 2.2 MB, from 2.6.

### Fixed
- Clicking a notification opens the conversation it came from, not the one
  that arrived last.
- A notification the page withdraws leaves the desktop too, and stops a ring.
  One you dismiss on the desktop is reported to the page.
- A message containing `<3` or `&` no longer loses its text on a notification
  server that reads markup, such as KDE Plasma's.

## [2.7.0] - 2026-09-19

### Changed
- **The licence is now the GNU AGPL-3.0-or-later**, where it was MIT. Use it,
  change it, share it, run it for anything — but a distributed or
  network-served modified version has to come back under the same licence.
  Copyright is held by one person on purpose, so a commercial licence stays
  possible for anyone the AGPL does not suit.
- The README is a page you can read in two minutes: what it does, how to
  install it, the shortcuts, and everything else folded away. The reasoning,
  the measurements and the traps live in `AGENTS.md` and `bench/`, which is
  where somebody working on it looks anyway.

### Added
- **It starts with your session**, in the background, behind the tray icon —
  so a message that arrives before you have opened anything still reaches you.
  Only the first run writes `~/.config/autostart`; after that your desktop's
  own startup panel wins, and turning it off stays off. Setting:
  `start_with_session`.
- **The tray icon says what is going on and switches the things you actually
  switch**: a line reading "Running in the background" or "Window open" with
  the unread count, then Start at login, Notifications, Notification sounds,
  Ring for calls, and Keep running when closed. They are written to
  `config.json` straight away.
- **An AUR package, `instacache-bin`**, published automatically from every
  stable release. A packaged copy knows it is packaged and leaves updating to
  `pacman -Syu` instead of offering to overwrite files pacman owns.

### Fixed
- **One call is one notification again.** Instagram re-posts a ringing call
  every few seconds under a single Notification API `tag`, which means "this
  replaces the previous one". instaCache ignored the tag, so a call arrived as
  a screen full of copies. The tag is now honoured, for messages as well.
- **No more "and by the way, you have an unread message"** a moment after the
  real notification. Once Instagram's own push has delivered once, the
  unread-count alert stops posting notifications of its own — it only plays
  the sound over a window you are looking at. It still speaks up on an account
  where push never delivers, which is what it was written for.
- **Notifications and their sounds actually arrive now.** Instagram delivers a
  message or a call over Web Push, from its service worker, and Qt WebEngine
  registers with no push service unless it is asked to. It was never asked, so
  `PushManager.subscribe()` failed with "push service not available",
  Instagram never registered, nothing was ever pushed, and the code that
  posted the notification and played the sound was never reached. The unread
  count moved because it is read from the page title, which needs no push at
  all — an app that counted your messages and never said a word. Measured
  against a local service worker, before and after: refused, then subscribed
  and delivered. New setting `push_notifications`, on for Instagram.

### Added
- **A message is heard even when nothing is pushed.** A message that arrives
  while the page is open is not pushed — the page is already connected and
  only changes its title — so the count going up is now an alert in its own
  right: a notification with its sound when you are not looking, and the sound
  alone over a window you are, where the page shows the message itself.
  Nothing is announced in the first twelve seconds after a load, so what was
  already waiting does not arrive again at every launch.
- An alert now asks whether the window is really in front — shown, focused,
  and not closed to the background — instead of only whether it is active. A
  hidden window that a compositor still calls active no longer swallows what
  it should have announced.

## [2.6.1] - 2026-09-18

### Fixed
- A call no longer rings over a window that is already in front: the page
  rings there by itself, and instaCache ringing over it was heard as a noise
  during the call. Answering in the main window also stops any ringing.
- A window opened again is nudged into drawing: Chromium draws only when
  something changed, so a page that had not changed since it was hidden could
  keep showing a frame whose GPU image was already gone — a blank page until a
  click. A two-pixel square in a corner is now changed for a few frames.
- Started with `--background`, the page is hidden from Chromium as well as
  from the screen; it was left thinking it was visible, drawing and playing
  for a window nobody could see.

## [2.6.0] - 2026-09-16

### Added
- **Sounds like a messenger.** A new message plays a short sound with its
  notification, and an incoming call rings on repeat until the window is
  opened, the notification is clicked or dismissed, or thirty seconds pass.
  The notification server plays message sounds where it can, so Do Not Disturb
  silences them; ringing checks it too. Settings: `notification_sounds`,
  `ring_for_calls`.
- Notifications are filed under the right application, with its icon — a
  site's own for a site's window.

### Changed
- **A site is not a messenger.** XCache, and any site added with `--add-site`,
  no longer keeps running when closed, has no tray icon, is not given the
  microphone or camera and does not ring. Closing it frees its memory. It keeps
  everything else Instagram's window has. A value written in a site's own
  config still wins.

### Fixed
- **Closing the window now really puts the page to rest.** Measured, a hidden
  window's page still thought it was visible: its timers ran at full speed and
  its videos kept playing, sound included. Videos and Reels are now paused, and
  Chromium is told the page is hidden. A call keeps going.
- **No blank screen when opening a closed window.** The page as it was left is
  shown at once, and the live page takes over when Chromium has drawn it — 78
  to 308 ms later on the reference machine. The 2.5.0 fix forced a redraw but
  still showed black while Instagram redrew.
- An update installed from outside the app — `instacache --update` in a
  terminal — is now noticed by a copy running in the background, which restarts
  into it instead of running the old version indefinitely.

## [2.5.0] - 2026-09-16

### Added
- **A tray icon** while instaCache runs, open or closed to the background:
  click to open or hide the window, right-click to quit or to restart into a
  downloaded update. The tooltip shows the unread count. Off with `tray_icon`;
  a desktop without a tray simply has no icon.

### Fixed
- A window opened again after being closed to the background came back with
  a blank page until something was clicked. It now draws at once.
- Opening a closed window from the menu answers faster: the running copy looks
  for a second launch every 80 ms while hidden, instead of every 250 ms.
- The notice shown the first time the window is closed says what to do in
  plain words, and points at the tray icon when there is one, instead of
  naming a setting in backticks.

## [2.4.0] - 2026-09-16

### Changed
- **Updates work the way a browser's do.** instaCache checks at startup and
  every 6 hours while it runs, installs a new release in the background, and
  lets it take over by restarting — on its own and invisibly when the window is
  closed and no call is running, or from an **Update ready — Restart** pill in
  an open window, which reopens the same page. Before, an update waited for you
  to quit and relaunch after a notification, which in the background could mean
  weeks.
- A system-wide install can be updated from the window: the pill asks for the
  administrator password through `pkexec`.
- The default `update_check_interval_hours` is 6. A config file still holding
  the old default of 24 is read as the new one.

### Added
- `--background` starts instaCache with its window hidden.

## [2.3.0] - 2026-09-16

Withdrawn within the hour, before anyone had downloaded it; everything in it
ships in 2.4.0.

### Added
- **Pages instead of tabs.** Whatever Instagram opens in a new tab or window —
  a call above all — appears in the same window over Instagram, with a small
  back button. Opening another page replaces it, so the window stays one
  application.
- **Calls keep running while you browse.** Going back from a call hides it
  rather than ending it; a pill at the top of the window returns to it or ends
  it, and the page closes by itself when the call does.
- **Closing the window keeps instaCache running**, so opening it again is
  instant and notifications keep arriving. `Ctrl+Q` quits. Measured with a warm
  cache, a cold launch spends 2 to 2.5 seconds before the feed shows, almost all
  of it in Qt WebEngine, Chromium and Instagram's own loading; this is the part
  a reopened window skips. Off with `run_in_background`; you are told once.
- **Unread count on the task bar icon**, read from Instagram's title and sent
  through Unity's launcher API. Off with `unread_badge`.
- `Ctrl+1` to `Ctrl+4` jump to the feed, Explore, Reels and Direct through
  Instagram's own links, without reloading the page.
- The mouse's back and forward buttons also leave a page or a call.
- `tests/scene/run.sh` runs the QML scene under qmltestrunner, off screen,
  with a stand-in for the Rust bridge.

### Changed
- `Ctrl+W` closes the page on top, and the window when there is none; it no
  longer quits. `Ctrl+Q` still does.
- An instance left running in the background asks every hour whether an update
  check is due, instead of only at startup.
- The French README is gone; the documentation is English only.

### Fixed
- Calls in Direct can use the microphone and camera. Both were refused to
  every page, Instagram included. They are now granted to the hosts in
  `internal_domains`, and the new `calls` setting turns that off.
- `Esc` now reaches Instagram outside fullscreen. The shortcut took the key
  even when it had nothing to do with it, so Instagram's dialogs did not close
  on it.

## [2.2.1] - 2026-08-25

### Fixed
- A menu entry now names the installed binary rather than whichever copy
  created it. Running `--add-site` from a build tree wrote an entry pointing
  into `target/debug`, so the site stopped opening as soon as that binary was
  rebuilt or removed. The installed copy is preferred, the running one is the
  fallback for an install that is not on `PATH`.

## [2.2.0] - 2026-08-25

### Added
- **XCache**, X in its own window, is set up by the installer. It is the only
  site instaCache ships, and it is added once: the rule is "this profile has
  never existed", not "this entry is missing", so a site somebody removes stays
  removed instead of coming back with the next update. `--setup-sites` runs the
  same step by hand.

### Fixed
- A site's icon is installed into the icon theme and named there, instead of
  being pointed at by absolute path from the entry. `Icon=` accepts a path, and
  the application menu honoured it, but a task bar resolving a window to an
  application goes through the icon theme — which is why the menu showed the
  site's logo while the task bar still showed instaCache's. Removing a site
  removes its icon again; `uninstall.sh` clears any that are left.
- Adding a site now refreshes KDE's cache as well as the freedesktop ones. A
  new entry was otherwise invisible to the task bar until the next login, which
  made the icon look wrong when it was merely not yet known.

## [2.1.1] - 2026-08-25

### Fixed
- A site added to the menu now keeps its own icon **in the task bar**, not just
  in the application menu. Its window announced `instacache` like every other,
  so the task bar matched it to `instacache.desktop` and drew instaCache's icon
  over the site's.

  The cause is worth writing down: `QCoreApplication::setApplicationName` does
  not set the Wayland `app_id`. Qt's Wayland plugin calls
  `QGuiApplication::desktopFileName()` and passes that to
  `xdg_toplevel::set_app_id`, ignoring the application name entirely. No Rust
  binding exposes `setDesktopFileName`, so this release adds a `build.rs` and
  the one C++ call in the codebase to make it. A wrong icon in the task bar and
  the right one in the menu is the signature of exactly this mistake.

## [2.1.0] - 2026-08-25

### Changed
- **Threads is no longer part of the app.** It was in the allowed-host list by
  choice rather than necessity — Instagram works without it — so a click on
  Instagram's Threads button now leaves for the system browser like any other
  link to a different application. Name `threads.com` in `internal_domains` to
  put it back.
- **The right-click menu is off.** In a window that exists to be one
  application it is browser chrome — Back, Forward, View Source, Inspect — and
  it covers the page while Instagram's own right-click handling stops working.
  This is a trade-off rather than a free win: it also removes "Save image as"
  and "Copy link address", so `context_menu: true` brings the menu back.

### Added
- **`--add-site`: another site, in its own window, with its own icon.**
  `instacache --add-site X https://x.com/ --domains x.com,twimg.com` writes a
  profile and a `.desktop` entry, and X appears in the application menu as its
  own application — own window, own session, own cache, own cookies. Nothing in
  the window was ever Instagram-specific; only the allowed-host list was, and
  that became configurable in the same release.

  `--domains` defaults to the URL's own host, which is right for a site that
  serves everything itself and wrong for one whose images come from a separate
  CDN, so it can be stated. `--list-sites` shows what has been added and
  `--remove-site` takes an entry back out without touching the session behind
  it.

  **A site keeps its own logo.** It is taken from the site: the largest icon it
  declares in its markup, or its `/favicon.ico`. GitHub publishes a 512x512 one
  and gets that; X declares none, so its favicon is used. The format is decided
  by the bytes rather than the file name, because `x.com/favicon.ico` is
  actually a PNG and writing it as `icon.ico` produces a file some icon loaders
  refuse. The image lands in the profile's own directory and the entry points
  at it by absolute path, which the specification allows -- so nothing is
  installed into the shared icon theme, and clearing a session or a cache never
  takes the icon with it. `--icon` overrides the choice; a site that publishes
  nothing usable keeps instaCache's own icon.

  Each site gets its own window class, `instacache-<profile>`, so the desktop
  gives it a separate icon instead of piling every window under one. The class
  and the entry's `StartupWMClass` come from the same function, because a
  disagreement between them shows the window as a second, unnamed item next to
  its own launcher. `uninstall.sh` removes the entries it finds.
- `user.js`: JavaScript in `~/.config/instacache/user.js` runs on every page
  once it has loaded, in the page's own world. Qt WebEngine implements no
  extension API — no Chrome Web Store, no `.crx`, no uBlock — so this is the
  nearest thing to one. It is trusted completely; a mistake in it is reported
  to the console rather than breaking the page, but it is your file running
  with the page's privileges.
- `internal_domains`, per profile: which hosts are allowed to render inside the
  window. It is an allow-list — naming `x.com` lets in `x.com` and its
  sub-domains, not the web — which means a second profile can now be a
  dedicated window for another site: point `home_url` at it and name its
  domains. An empty list restores the default rather than locking the window.
- The bench can now show whether the disk cache is doing anything, by counting
  the requests that reach the server rather than timing a transfer that is too
  fast over loopback to time. Measured: a cold start fetches 12 assets, a warm
  start after a restart fetches none, and still loads them with the files
  deleted from the server.

## [2.0.2] - 2026-08-24

### Fixed
- The release job states its shell instead of relying on the container's
  default. 2.0.1 was tagged but never published: inside a container the shell
  falls back to `sh` when bash is not found, and the version check uses
  `set -o pipefail`, which dash rejects with an exit code that reads as a
  build failure. Nothing in the application changed between 2.0.0 and 2.0.2.

## [2.0.1] - 2026-08-24

### Fixed
- Release builds are produced inside Debian 12 rather than on the runner's own
  Ubuntu. 2.0.0 was tagged but never published: its build failed on both
  architectures because the runner carried Qt 6.2, below the Qt 6.4 baseline
  this project documents. Debian 12 is the one environment with both the right
  Qt and a glibc old enough for the binary to start there — the newer Ubuntu
  that has Qt 6.4 would have locked Debian 12 out. Nothing in the application
  changed between 2.0.0 and 2.0.1.

## [2.0.0] - 2026-08-24

### Changed
- **The rendering engine is now Qt WebEngine instead of WebKitGTK.** A Reels
  feed builds and throws away a video about twice a second, and WebKit builds a
  fresh GStreamer pipeline for each one on the thread that also runs the page.
  On the reference machine that cost 78 frames over 50 ms in a 40-second run;
  the same run on Qt WebEngine costs 1 to 6 across five runs, and video shows
  its first frame in about 50 ms instead of 264. Chromium reuses its decoders; WebKit does not, and no
  WebKit setting closed the gap — `bench/README.md` lists everything that was
  tried, with numbers.

  The engine is still the distribution's, still linked dynamically and still
  never vendored. What it costs: the binary grows from 517 KB to 2.1 MB of
  Rust-to-Qt glue, and the dependency becomes `qt6-webengine` rather than
  `webkit2gtk-4.1` plus a GStreamer plugin set. Qt 6.4 is the baseline, which
  is what Debian 12 ships.
- `video_decoding` and `hardware_acceleration` keep their names and their
  meaning, but are now carried out as Chromium command-line flags rather than
  GStreamer plugin ranks. `gpu`, the default, switches on the VA-API decoding
  Chromium disables on Linux. An existing `config.json` needs no change.
- The default user agent reports Chrome on Linux instead of Safari on Linux.
  Instagram serves different code to different engines, and claiming Safari on
  a Chromium engine is a bug waiting to happen rather than a useful disguise.
  The system is still reported honestly, because Instagram puts it in its
  login-alert emails. A config still holding either old default is migrated; a
  hand-picked one is left alone.
- Desktop notifications go out over D-Bus directly instead of through GIO, and
  a click on one still raises the window and reaches the page.
- Only one window per profile still opens, now over a Unix socket in
  `XDG_RUNTIME_DIR` rather than a GtkApplication D-Bus name. A socket left
  behind by a process that died is cleaned up rather than treated as a running
  instance.

### Migration
- **You will be signed in again on the first launch.** A Chromium engine cannot
  read WebKit's cookie jar or local storage, so the session does not carry
  across. This is the one thing the update cannot do for you.
- The old engine's files stay behind, unused, in
  `~/.local/share/instacache`: `cookies.sqlite`, `localstorage/`,
  `serviceworkers/`, `storage/` and `mediakeys/`. Deleting them is safe and
  frees a few hundred kilobytes; keeping them costs nothing either.

### Added
- `bench/`, the measurement harness itself: the churn page, a collector, a
  runner for six engines and every number established so far. It used to live
  outside the repository, which meant claims about smoothness had to be taken
  on trust. Its clips are generated by a script, so nothing binary is
  committed.

### Fixed
- The stated cause of the stutter was wrong, and had been for a while.
  WebKit's MediaSource path handled a churning feed at 4 late frames; the path
  that stalled is the plain `<video src="…mp4">` one, which is what a Reels
  feed uses. The old bench only ever exercised the other path.

### Removed
- `video_gl_sink`, which existed only for a WebKit GStreamer sink. The measured
  improvement it carried — 78 late frames down to 20-30 — is superseded by the
  engine change and kept in the history.

## [1.2.0] - 2026-08-24

### Changed
- The user agent reports Linux instead of macOS. Instagram puts the user
  agent's operating system in its login-alert emails, so a Linux machine
  announcing macOS made those alerts read as though somebody else had signed
  in. A config still holding the old macOS string is migrated; a
  hand-picked one is left alone.
- `hardware_video_decoding` becomes `video_decoding`, with `gpu`, `software`
  and `auto`. `gpu` stays the default and is now backed by measurement rather
  than by reading GStreamer's rank table.

### Added
- `allow_autoplay_with_sound`, on by default. WebKit silences any video that
  starts without a click, which in a dedicated Instagram window reads as the
  app muting itself.
- A jank meter in the stress harness. It counts frames over 50 ms from inside
  the page, which is what a person perceives; CPU averages do not measure
  stutter at all.

### Known
- A Reels feed stutters, and the decoder is not the cause. WebKit gives every
  `<video>` its own GStreamer pipeline and a feed builds one about twice a
  second; the same streams playing without that churn produce 2 late frames
  instead of 27. The cost is in WebKit's Media Source implementation. See
  "Video performance" in the README for the numbers.

## [1.1.1] - 2026-08-24

### Fixed
- The app aborted while browsing. The loading bar cancelled a one-shot GLib
  timeout that had already fired and removed itself, so `SourceId::remove`
  panicked on an id GLib had since handed to somebody else — and with
  `panic = "abort"` the panic took the whole process down. No timeout source is
  cancelled any more; a generation counter decides whether a pending action is
  still wanted. Reproduced with `cargo run --example stress` before the fix and
  survived 83 navigations after it.
- Clicking a desktop notification could abort the same way. The handler held a
  `RefCell` borrow while running page JavaScript that can post another
  notification, which writes to that same cell.

### Added
- `allow_autoplay_with_sound`, on by default. WebKit follows the web's rule
  that a video starting without a click must be silent, which in a dedicated
  Instagram window reads as the app muting itself.
- `cargo run --example stress`, a harness that drives the browser from
  JavaScript. It reproduces crashes that only appear while scrolling, on
  machines where injected input and screenshots do not work — a remote desktop,
  for instance. It drives a local page by default and never touches a real site
  unless asked.

## [1.1.0] - 2026-08-24

### Added
- Self-updating. instaCache is installed from an archive, so nothing else would
  ever update it. It now asks GitHub once a day for a newer release and, when
  the install is one the user can write to, downloads it, verifies its SHA-256
  and installs it in the background, then says to restart. `instacache
  --update` does it on demand. Controlled by `auto_update` and
  `update_check_interval_hours`.
- One-line installer: `curl -fsSL .../get.sh | sh` downloads the release for
  the current architecture, verifies its published SHA-256 and runs the
  installer inside it.
- `install.sh` now installs the missing system packages itself instead of only
  naming them, through the distribution's package manager, after showing the
  exact command.
- The installer leaves `uninstall.sh` in `<prefix>/share/instacache/`, so a
  one-line install can still be undone.
- A loading bar that follows Instagram's in-app navigation, not just real page
  loads — those never fire `load-changed`, so the previous bar only ever moved
  at startup.
- Automatic recovery when WebKit's rendering process dies, replacing the grey
  unresponsive area with a reload and, after repeated crashes, an explanation.

### Changed
- `hardware_acceleration` defaults to `always`. Under `auto`, WebKit switched
  compositing modes mid-page, which appeared as single-frame freezes during
  video playback.
- GPU video decoders are preferred over the software ones through
  `GST_PLUGIN_FEATURE_RANK`, controlled by the new `hardware_video_decoding`
  setting.
- `enable_media_capabilities` is on, so Instagram can query what this machine
  decodes well before choosing a stream.

### Removed
- The Arch `PKGBUILD` and the AUR submission path. The one-line installer
  covers every distribution, including Arch.

## [1.0.0] - 2026-08-24

First release.

### Added
- Native GTK 3 + WebKitGTK 4.1 window hosting Instagram, in a 517 KB binary.
- Persistent, aggressive disk cache (`CacheModel::WebBrowser`) rooted in
  `~/.cache/instacache`, so a warm start reuses everything already downloaded.
- Persistent session: cookies in SQLite, local storage, IndexedDB and service
  workers all survive a restart, so you stay signed in.
- Window geometry, maximized state and zoom level remembered between runs,
  including when the session ends via `SIGTERM`.
- First-run window sized from the monitor's usable area instead of a fixed
  default.
- Keyboard navigation: reload, reload-without-cache, back, forward, home,
  zoom, fullscreen and quit.
- Links outside Instagram and the Meta hosts its login needs open in the
  system browser instead of inside the app.
- Web notifications forwarded to the desktop notification daemon, with a
  click routed back into the page.
- Downloads saved to the XDG download directory under a non-colliding name.
- Branded offline page shown instead of WebKit's default error page.
- Named profiles (`--profile work`) for running several accounts side by side.
- Optional user stylesheet at `~/.config/instacache/user.css`.
- `install.sh` / `uninstall.sh` for any distribution.
- Tag-triggered GitHub/Gitea Actions workflow producing x86_64 and aarch64
  archives.
