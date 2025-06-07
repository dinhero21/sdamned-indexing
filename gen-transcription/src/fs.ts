import { type PathLike } from 'fs';
import { access, constants } from 'fs/promises';

export async function exists(path: PathLike): Promise<boolean> {
  return access(path, constants.R_OK | constants.W_OK)
    .then(() => true)
    .catch(() => false);
}
