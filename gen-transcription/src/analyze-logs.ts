import { readFile } from 'fs/promises';

const text = await readFile('logs.txt', 'utf8');
const lines = text.split(/\r?\n/);

const unfinished = new Set<string>();

for (const line of lines) {
  const startMatch = line.match(/^transcribing (.*)$/);
  if (startMatch !== null) {
    unfinished.add(startMatch[1]);
  }

  const endMatch = line.match(/^(.*): .*$/);
  if (endMatch !== null) {
    unfinished.delete(endMatch[1]);
  }
}

console.log(unfinished);
