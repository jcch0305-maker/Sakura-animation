# A little place for us — 3D ASCII wallpaper

A procedural 3D cherry tree with two stylized people beneath it, falling petals and a gentle orbiting camera. No libraries, remote assets, internet, Python, Node or build step are required for the HTML preview. It is a full-screen animation, not an actual system desktop wallpaper.

## Preview and edit (Windows, Mac, Linux)
1. Extract this archive into a folder.
2. Double-click `index.html` (open in Chrome, Edge or Safari). Alternatively use the browser's File > Open File.
3. Edit `index.html` in VS Code. Search for `const SETTINGS` to change the text, colors, columns, FPS or petal count. Save and refresh the browser.
4. Space = pause, A = toggle between ASCII and a low-resolution color-buffer view, F = full screen. The top-right buttons do the same. Escape usually leaves browser full screen. In the Mac app use the green window button or F to toggle native fullscreen.

## How the 3D code works
- `tube(a,b,r1,r2,color)` creates a tapered cylinder between XYZ points; branches and limbs are connected cylinders.
- `ellipsoid(center,r,color)` creates a triangle mesh, with radii in X/Y/Z. It makes heads, clothing, blossom volumes, etc.
- `boughs` controls the shape and spread of the tree. A seeded random generator adds smaller branches and blossoms.
- `person(origin,angle,shirt,hair,pants)` models a lying figure; the two calls place two figures into the scene.
- `camera(t)` converts 3D positions to screen coordinates (orthographic projection).
- `raster()` depth-tests triangle fragments. `draw()` uses each grid cell's lit color and brightness to select a character. The underlying 3D model is the same in both display modes.
- `loop()` updates elapsed time, petals and camera.

## Build a Mac app from Windows using GitHub
Create an empty GitHub repo, then push this folder, including `.github/workflows/build.yml`. From a terminal opened in this folder:
```
git init
git add .
git commit -m "Create Sakura ASCII wallpaper"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPOSITORY.git
git push -u origin main
```
In the repository open Actions > Build Sakura macOS app. After a successful run download the Sakura-macOS artifact. Extract the outer zip and send the inner `Sakura-macOS.zip`, which preserves the app bundle. On a Mac with Xcode command line tools you can instead run `bash build-macos.sh`.

The Swift/WKWebView wrapper builds a universal app (Intel and Apple Silicon, target macOS 12+). The recipient does not need a compiler or any other software. Build script uses an ad hoc signature, not Developer ID signing or Apple notarization. macOS may block the app; share the HTML as a no-install backup. Do not disable Gatekeeper. Native build not tested in this Linux environment. Browser rendering and controls tested using Chromium with the HTML loaded into a browser page; local file navigation was restricted by the test environment.
