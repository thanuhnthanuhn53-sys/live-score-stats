/* Two-heap running median. Insert O(log n), median O(1). No sorting of earlier scores. */
class Heap {
  constructor(cmp) { this.a = []; this.cmp = cmp; }
  get size() { return this.a.length; }
  peek() { return this.a[0]; }
  push(v) {
    const a = this.a; a.push(v);
    let i = a.length - 1;
    while (i > 0) {
      const p = (i - 1) >> 1;
      if (this.cmp(a[i], a[p]) < 0) { [a[i], a[p]] = [a[p], a[i]]; i = p; } else break;
    }
  }
  pop() {
    const a = this.a, top = a[0], last = a.pop();
    if (a.length) {
      a[0] = last;
      let i = 0;
      for (;;) {
        const l = 2 * i + 1, r = l + 1; let m = i;
        if (l < a.length && this.cmp(a[l], a[m]) < 0) m = l;
        if (r < a.length && this.cmp(a[r], a[m]) < 0) m = r;
        if (m === i) break;
        [a[i], a[m]] = [a[m], a[i]]; i = m;
      }
    }
    return top;
  }
}
class MinHeap extends Heap { constructor() { super((x, y) => x - y); } }
class MaxHeap extends Heap { constructor() { super((x, y) => y - x); } }

const INT_MIN = -2147483648, INT_MAX = 2147483647;

class RunningMedian {
  constructor() {
    this.low  = new MaxHeap();  // lower half, top = largest of the low scores
    this.high = new MinHeap();  // upper half, top = smallest of the high scores
    this.entries = [];          // scores in arrival order
    this.history = [];          // median after each insertion
    this.sum = 0;
  }
  get count() { return this.entries.length; }
  add(x) {
    if (!Number.isInteger(x) || x < INT_MIN || x > INT_MAX)
      throw new RangeError('Enter a whole number between -2,147,483,648 and 2,147,483,647.');
    const side = (this.low.size === 0 || x <= this.low.peek()) ? 'lower' : 'upper';
    (side === 'lower' ? this.low : this.high).push(x);
    let moved = false, movedVal = null;
    if (this.low.size > this.high.size + 1) {
      movedVal = this.low.peek();
      this.high.push(this.low.pop()); moved = true;
    } else if (this.high.size > this.low.size) {
      movedVal = this.high.peek();
      this.low.push(this.high.pop()); moved = true;
    }
    this.entries.push(x); this.sum += x;
    const median = this.median();
    this.history.push(median);
    return { median, side, moved, movedVal };
  }
  median() {
    if (!this.count) return null;
    return this.low.size > this.high.size
      ? this.low.peek()
      : (this.low.peek() + this.high.peek()) / 2;
  }
  mean() { return this.count ? this.sum / this.count : null; }
}
