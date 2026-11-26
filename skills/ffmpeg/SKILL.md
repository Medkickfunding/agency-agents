---
name: ffmpeg
description: Encode, convert, trim, concatenate, scale, compress and mux video and audio with the FFmpeg CLI. Use for any post-render video step: web-ready MP4s, GIFs, loudness normalization, audio replacement, frame extraction, and image-sequence encoding.
---

# FFmpeg

Repo: https://github.com/FFmpeg/FFmpeg · Docs: https://ffmpeg.org/ffmpeg.html

## Install

```bash
brew install ffmpeg          # macOS
sudo apt install ffmpeg      # Debian/Ubuntu
winget install ffmpeg        # Windows
```

## Recipes

```bash
# Inspect
ffprobe -v error -show_entries format=duration:stream=codec_name,width,height,r_frame_rate -of json in.mp4

# Web-ready H.264 MP4 (plays everywhere, starts before fully downloaded)
ffmpeg -i in.mov -c:v libx264 -crf 20 -preset slow -pix_fmt yuv420p -c:a aac -b:a 160k -movflags +faststart out.mp4

# Trim without re-encoding (cuts land on keyframes)
ffmpeg -ss 00:00:05 -to 00:00:12 -i in.mp4 -c copy clip.mp4

# Frame-accurate trim (re-encodes)
ffmpeg -i in.mp4 -ss 5 -to 12 -c:v libx264 -crf 18 -c:a aac clip.mp4

# Scale to 1080 wide, keep aspect, even height
ffmpeg -i in.mp4 -vf "scale=1080:-2" out.mp4

# 9:16 vertical crop from 16:9
ffmpeg -i in.mp4 -vf "crop=ih*9/16:ih,scale=1080:1920" vertical.mp4

# Image sequence to video
ffmpeg -framerate 30 -i frames/%05d.png -c:v libx264 -crf 18 -pix_fmt yuv420p out.mp4

# Replace audio, end at the shorter stream
ffmpeg -i video.mp4 -i music.mp3 -map 0:v -map 1:a -c:v copy -c:a aac -shortest out.mp4

# Loudness normalize to -14 LUFS (social platforms)
ffmpeg -i in.mp4 -af loudnorm=I=-14:TP=-1.5:LRA=11 -c:v copy out.mp4

# High-quality GIF (two-pass palette)
ffmpeg -i in.mp4 -vf "fps=15,scale=640:-1:flags=lanczos,split[a][b];[a]palettegen[p];[b][p]paletteuse" out.gif

# Concatenate files with identical codecs
printf "file '%s'\n" a.mp4 b.mp4 c.mp4 > list.txt
ffmpeg -f concat -safe 0 -i list.txt -c copy joined.mp4

# Burn in subtitles
ffmpeg -i in.mp4 -vf subtitles=captions.srt out.mp4

# Extract one frame as a thumbnail
ffmpeg -ss 3 -i in.mp4 -frames:v 1 thumb.jpg

# Transparent ProRes 4444 (for editors) / WebM VP9 with alpha (for web)
ffmpeg -framerate 30 -i f/%05d.png -c:v prores_ks -profile:v 4444 -pix_fmt yuva444p10le out.mov
ffmpeg -framerate 30 -i f/%05d.png -c:v libvpx-vp9 -pix_fmt yuva420p -b:v 0 -crf 30 out.webm
```

## Rules

- Always add `-pix_fmt yuv420p` for H.264 meant for browsers or phones. Without it, many renders come out 4:4:4 and fail to play on iOS.
- `-movflags +faststart` on every MP4 that goes on the web.
- CRF: 18 is near-lossless, 23 is the x264 default, 28 is visibly soft. Each +6 roughly halves the file size.
- `-c copy` is instant but cannot cut between keyframes or change resolution.
- `-2` in `scale` keeps the dimension even, which H.264 requires.
- HEVC (`libx265 -tag:v hvc1`) is about 40% smaller than H.264 at equal quality but some browsers still skip it. Ship H.264 as the default.
- Put `-ss` before `-i` for fast seeking; after `-i` for frame accuracy.
