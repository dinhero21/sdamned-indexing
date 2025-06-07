#!/usr/bin/env bash

# although this works, smoothing the image ended up degrading the performance of the transcription
# ig because gpt-4.1-mini was trained with way more images with jpeg artifacts than quantsmooth ones

smooth () {
  filename="$1"
  input="comics/$filename"
  output="smooth/$filename"

  if [[ ! "$(file "$input")" =~ 'JPEG'* ]]
  then
    echo "$input is not a JPEG, skipping..."
    return
  fi

  jpegqs -q 6 -n 10 "$input" "$output"
}

export -f smooth

mkdir -p smooth

ls comics | parallel -j 1 --bar -- smooth
