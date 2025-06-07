# Slightly Damned Indexing

Inspired by [ohnorobot](https://www.ohnorobot.com/index.php?comic=801)

## FS Structure Explanation

- `/comics`: files downloaded from https://www.sdamned.com/comics/, scraped from https://www.sdamned.com/comic/
- `/smooth`: smoothly decoded jpegs from `/comics`, via [jpegqs](https://github.com/ilyakurdyukov/jpeg-quantsmooth), [unused](./gen-smooth.sh)
- `/transcription`: transcription of images from `/comics`, [using gpt-4.1-mini](./gen-transcription/README.md)
