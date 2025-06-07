at first, I tried using tesseract
and, while it seemed promising:

- it only worked with black text on a white background
- it had a ~10% error rate
- it would considerably fragment the text

I then tried multimodal large language models and they worked pretty much perfectly
they were able to:

- transcribe ALL text, no matter the condition (Death's dialogue, no background, rotated)
- identify characters (although poorly, that's why I don't use it)
- transcribe non-linearly, instead of right to left, top to bottom

the only real issue I had was with repeating text ([Dig Dig Dig Dig](/comics/98.jpg))
