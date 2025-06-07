export class Queue {
  public readonly concurrency: number;

  constructor(concurrency: number) {
    this.concurrency = concurrency;
  }

  private running: number = 0;

  private readonly onPromiseEndCallbacks: Set<VoidFunction> = new Set();

  public add(promise: Promise<unknown>): Promise<void> {
    this.running++;
    promise.finally(() => {
      this.running--;
      for (const callback of this.onPromiseEndCallbacks) {
        callback();
      }
    });

    return this.free();
  }

  public free(): Promise<void> {
    if (this.running < this.concurrency) {
      return Promise.resolve();
    }

    return new Promise((resolve) => {
      this.onPromiseEndCallbacks.add(resolve);
    });
  }
}
