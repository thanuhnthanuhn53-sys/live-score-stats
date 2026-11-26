# Live Score Statistics System

## The Problem

Maintaining a running median over a live stream of scores is expensive if you re-sort the whole list after every insertion — that takes O(n log n) per score, or O(n² log n) total. This project solves it in **O(log n) per insertion and O(1) per median query** using a two-heap data structure, so the median is always instant, even with 100,000 scores.

## How the Two-Heap Method Works

The scores are partitioned into two halves at all times:

- **`_low` (max-heap)** holds the lower half. Its root is the largest score in the lower half.  
- **`_high` (min-heap)** holds the upper half. Its root is the smallest score in the upper half.

**Invariants maintained after every insertion:**

1. Every score in `_low` ≤ every score in `_high`.
2. The sizes differ by at most one (`|_low.size − _high.size| ≤ 1`).

**Inserting a score:**

1. Route it to `_low` if it is ≤ the current max of `_low`, otherwise to `_high`.
2. Rebalance by moving the top of the larger heap to the smaller one if the sizes now differ by more than one.
3. Read the median: if sizes are equal, average the two tops; otherwise the root of the larger heap is the median.

**Example — `[5, 1, 9, 3]` → running medians `[5, 3, 5, 4]`:**

```
Add 5: _low=[5]            _high=[]       median = 5
Add 1: 1→low, top 5→high   _low=[1] _high=[5]   median = (1+5)/2 = 3
Add 9: 9→high, top 5→low   _low=[5,1] _high=[9]  median = 5
Add 3: 3→low, top 5→high   _low=[3,1] _high=[5,9] median = (3+5)/2 = 4
```

The heap always holds the two middle values at its tops, so no earlier scores ever need to be revisited.

## How to Run

Open `index.html` directly in any modern browser — no server, no build step, no dependencies to install.

```
# Just open it:
index.html
```

Chart.js is loaded from a CDN (cdnjs.cloudflare.com). The algorithm and all UI code are self-contained in `index.html`.

## Deliverables

| File | What it is |
|---|---|
| `index.html` | Main scoreboard — single working file with the two-heap algorithm inlined, all features |
| `median.js` | The algorithm as a standalone module (used by `tests.html`) |
| `tests.html` | Automated test suite — open in a browser and all results appear instantly |
| `README.md` | This file |

### Features in `index.html`

- **Scoreboard** — split-flap median display, stat cards (count, latest score, mean, heap tops)
- **History table** — running list of every score and the median after it (newest first, up to 200 rows rendered)
- **Heap view** — live SVG binary-tree diagram of both heaps after every insertion; highlights the new node (green) and any rebalance move (coral); shows up to 15 nodes per heap with a "+N more" count
- **Step log** — the last 10 insertions with a plain-English explanation of which half each score went to, whether a rebalance happened, and how the median was computed; toggleable
- **Mean vs median chart** — Chart.js line chart comparing running mean and median; use **Inject outlier** to see how an extreme score shifts the mean but not the median
- **Benchmark** — times the two-heap approach against a re-sort baseline at 1 k / 5 k / 10 k / 50 k / 100 k scores

## Running the Tests

Open `tests.html` in a browser. The page runs all tests immediately on load and shows a green **All N tests passed** summary or a list of failures. No server or build step needed.

**Tests cover:**
- The canonical example `[5, 1, 9, 3]` → `[5, 3, 5, 4]`
- Single item, all duplicates, negative values, mixed signs
- Int32 extremes (−2,147,483,648 and 2,147,483,647)
- Rejection of non-integers (1.5), NaN, and out-of-range values (2,147,483,648)
- Heap invariant check over 500 random insertions
- 200 random streams of up to 60 scores each, every intermediate median verified against a sort-based reference
- 100,000 scores in a single stream, final median verified against sort

## Running the Benchmark

1. Open `index.html` in a browser.
2. Scroll to the **Benchmark** section and click **Run benchmark**.
3. The table shows measured heap times and re-sort times (up to 5,000 scores measured, larger sizes estimated from the O(n² log n) sort complexity).

The benchmark uses its own private `RunningMedian` instance and never touches the live scoreboard.

## Constraints

- Up to **100,000 scores**, **32-bit signed integers** (−2,147,483,648 to 2,147,483,647)
- Insert-only (no deletions), scores accepted one at a time or via a `.txt`/`.csv` replay file
- Works offline (algorithm and UI are self-contained; only Chart.js requires a network connection)
- Deployed on GitHub Pages: open `index.html` directly
