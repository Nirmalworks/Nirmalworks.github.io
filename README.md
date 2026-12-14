# Nirmal Kumar Jagannathan

Personal homepage. Static HTML, no build step.

## Publish on GitHub Pages
1. Create a public repository named `Nirmalworks.github.io`.
2. Upload everything in this folder (keep the `assets` folder structure).
3. Settings → Pages → Deploy from branch → `main` / root.
4. The site appears at https://nirmalworks.github.io/ within a minute or two.

## Front-page loops
Each entry's thumbnail is a short silent video in `assets/thumbs/` that autoplays and loops.
To replace one with a clip from a demo video:

```
./make_thumbs.sh mosaic  path/to/mosaic_video.mp4      30 10 2
./make_thumbs.sh msec    path/to/black_composite_video.mp4 0 10 2
./make_thumbs.sh coordination path/to/coordination_demo.mov 20 10 2
./make_thumbs.sh inspection   path/to/inspection_demo.mov  15 10 2
```
Arguments: name, video, start (s), length (s), speed-up factor.

## Demo videos
The video links point to Google Drive. Set each file to "Anyone with the link can view" so visitors can play it.
