import { mkdir, readdir, readFile } from 'fs/promises';
import OpenAI from 'openai';
import { basename } from 'path';
import { Queue } from './queue.ts';
import { createWriteStream } from 'fs';
import { exists } from './fs.ts';

const OVERRIDE: boolean = false;

// ensure to be at the root of the repo
if (basename(process.cwd()) === 'gen-transcription') {
  process.chdir('..');
}

await mkdir('transcription', { recursive: true });

const openai = new OpenAI();

const SYSTEM_PROMPT = [
  'Input: page of the webcomic Slightly Damned as image.',
  'Output: extraction of ALL text in the image separated by newlines.',
  'continuous text blocks (speech bubbles) must not have any line breaks.',
  // 'use markdown for formatting.',
  'do not include the header (Slightly Damned), author signature (chu), copyright notice, or other similarly "meta" text unrelated to the content itself.',
  'in case the image does not have any text, answer with "[no text]".',
].join('\n');

const pages = await readdir('comics');

const queue = new Queue(10);

for (const page of pages) {
  await queue.add(
    (async () => {
      console.log('transcribing', page);
      console.time(page);

      await transcribe(page).catch((error) => {
        console.error(`promise rejection while transcribing ${page}:`, error);
      });

      console.timeEnd(page);
    })(),
  );
}

async function transcribe(filename: string): Promise<string | void> {
  const outputFilename = filename.replace(/.[^.]*$/, '.txt');
  const outputFilepath = `transcription/${outputFilename}`;

  if (!OVERRIDE && (await exists(outputFilepath))) return;

  const stream = createWriteStream(outputFilepath);

  const filepath = `comics/${filename}`;
  const base64 = await readFile(filepath, 'base64');
  const url = `data:image/jpeg;base64,${base64}`;

  const response = openai.responses.stream({
    model: 'gpt-4.1-mini',
    input: [
      {
        type: 'message',
        role: 'system',
        content: SYSTEM_PROMPT,
      },
      {
        type: 'message',
        role: 'user',
        content: [
          {
            type: 'input_image',
            image_url: url,
          } as any /* the types are wrong */,
        ],
      },
    ],
    temperature: 0,
    max_output_tokens: 8192,
  });

  response.on('abort', () => {});

  let textWindow = '';

  let aborted = false;
  response.on('response.output_text.delta', (event) => {
    if (aborted) return;

    stream.write(event.delta);

    textWindow += event.delta;
    textWindow = textWindow.slice(-100);

    if (textWindow.length === 100 && isRepetition(textWindow)) {
      response.abort();
      aborted = true;
      stream.write('[aborted]');
      console.warn(`warning: aborted while transcribing ${filename}`);
    }
  });

  response.on('response.incomplete', (event) => {
    stream.write(`[incomplete, ${event.response.incomplete_details}]`);
    console.warn(
      `warning: incomplete (${event.response.incomplete_details}) while transcribing ${filename}`,
    );
  });

  const { promise, resolve, reject } = Promise.withResolvers<string>();

  response.on('response.output_text.done', (event) => {
    resolve(event.text);
  });

  response.on('error', reject);

  return promise;
}

function isRepetition(string: string) {
  tokenLength: for (
    let tokenLength = 1;
    tokenLength <= 10 && tokenLength <= string.length / 2;
    tokenLength++
  ) {
    const firstToken = string.slice(-tokenLength);

    let i = 2 * tokenLength;

    for (; i <= string.length; i += tokenLength) {
      if (string.slice(-i, -i + tokenLength) !== firstToken) {
        continue tokenLength;
      }
    }

    return true;
  }

  return false;
}
