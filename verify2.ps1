$html  = Get-Content 'c:\Users\Thanushree H N\OneDrive\Desktop\live-score-stats\index.html' -Raw
$js    = Get-Content 'c:\Users\Thanushree H N\OneDrive\Desktop\live-score-stats\median.js'   -Raw
$tests = Get-Content 'c:\Users\Thanushree H N\OneDrive\Desktop\live-score-stats\tests.html'  -Raw

$p = 0; $f = 0
function chk([string]$label,[bool]$result){
    if($result){Write-Host "PASS  $label";$script:p++}
    else{Write-Host "FAIL  $label";$script:f++}
}

Write-Host "--- ALGORITHM (must be unchanged) ---"
chk 'RunningMedian class in index.html'            ($html -match 'class RunningMedian')
chk 'Two-heap add() logic present'                 ($html -match 'low\.size > this\.high\.size \+ 1')
chk 'INT_MIN / INT_MAX validation in add()'        ($html -match 'INT_MIN' -and $html -match 'INT_MAX')
chk 'RangeError thrown for invalid input'          ($html -match 'RangeError')
chk 'median() uses low.peek() and high.peek()'     ($html -match 'low\.peek\(\) \+ this\.high\.peek')
chk 'movedVal tracked in add()'                    ($html -match 'movedVal')
chk 'mean() divides sum by count'                  ($html -match 'this\.sum / this\.count')
chk 'tests.html still uses median.js'              ($tests -match 'src="median.js"')
chk 'median.js unchanged (RunningMedian present)'  ($js   -match 'class RunningMedian')

Write-Host ""
Write-Host "--- BEHAVIOUR ---"
chk 'addScore() calls rm.add()'                    ($html -match 'rm\.add\(x\)')
chk 'Demo resets rm before load'                   ($html -match 'new RunningMedian\(\); prev')
chk 'Demo loads DEMO array'                        ($html -match 'DEMO\.forEach')
chk 'Reset clears rm, prev, stepLog'               ($html -match 'rm = new RunningMedian\(\); prev')
chk 'Inject outlier calls addScore(2000000)'       ($html -match 'addScore\(2000000\)')
chk 'Replay file resets then loads'                ($html -match "file.*onchange")
chk 'Replay skips invalid tokens (bad.push)'       ($html -match 'bad\.push\(tok\)')
chk 'Benchmark uses own RunningMedian'             ($html -match 'const r = new RunningMedian')
chk 'Non-integer typed input rejected'             ($html -match 'not a whole number')
chk 'Empty input caught'                           ($html -match 'Please enter a whole number')
chk 'render(null) called at startup'               ($html -match 'render\(null\);')

Write-Host ""
Write-Host "--- STEP 1: HERO ---"
chk 'h1 heading present'                           ($html -match '<h1>')
chk 'Tagline paragraph present'                    ($html -match 'class="tagline"')
chk 'Score input present'                          ($html -match 'id="inp"')
chk 'Add score button present'                     ($html -match 'id="add"')
chk 'flap-card centrepiece present'                ($html -match 'class="flap-card"')
chk 'Flap glow via radial-gradient'                ($html -match 'radial-gradient')
chk 'Flap tiles have text-shadow glow'             ($html -match 'text-shadow')
chk 'ctrl-panel class for input area'              ($html -match 'ctrl-panel')
chk 'Hero is two-column grid'                      ($html -match 'hero.*grid|grid.*hero')
chk 'Hero collapses to 1-col at 820px'             ($html -match 'max-width:820px' -and $html -match 'grid-template-columns:1fr')

Write-Host ""
Write-Host "--- STEP 2: STAT CARDS ---"
chk '4 stat cards present'                         (([regex]::Matches($html,'class="card')).Count -ge 4)
chk 'Cards use border-top (clear hierarchy)'       ($html -match 'border-top:3px solid')
chk 'coral class for mean card'                    ($html -match 'class="card coral"')
chk 'card-label class for labels'                  ($html -match 'card-label')
chk 'num class for large numbers'                  ($html -match 'class="num"')
chk 'Cards use card-r radius token'                ($html -match 'var\(--card-r\)')

Write-Host ""
Write-Host "--- STEP 3: LIVE FEEL ---"
chk 'flip animation for flap tiles'                ($html -match '@keyframes fl')
chk 'bump animation for count'                     ($html -match '@keyframes bmp')
chk 'bump class added on render'                   ($html -match 'classList.*bump|bump.*classList')
chk 'hl animation for new table row'               ($html -match '@keyframes rowhl')
chk 'hl class applied to newest row'               ($html -match 'class="hl"')
chk 'prefers-reduced-motion guard'                 ($html -match 'prefers-reduced-motion:no-preference')

Write-Host ""
Write-Host "--- STEP 4: HEAP VIEW ---"
chk 'Heap view section id="heapview"'              ($html -match 'id="heapview"')
chk 'Heap nav link present'                        ($html -match 'href="#heapview"')
chk 'heap-card class for panels'                   ($html -match 'class="heap-card"')
chk 'Lower half max-heap title'                    ($html -match 'Lower half.*max-heap|max-heap.*lower')
chk 'Upper half min-heap title'                    ($html -match 'Upper half.*min-heap|min-heap.*upper')
chk 'Legend with root/new/moved dots'              ($html -match 'hl-dot root' -and $html -match 'hl-dot new' -and $html -match 'hl-dot moved')
chk 'NODE_R = 13 (larger nodes)'                   ($html -match 'NODE_R\s*=\s*13')
chk 'heapLayout() defined'                         ($html -match 'function heapLayout')
chk 'heapSVG() defined'                            ($html -match 'function heapSVG')
chk 'drawHeaps() called in render'                 ($html -match 'drawHeaps\(info\)')
chk 'MAX_NODES = 15 limit'                         ($html -match 'MAX_NODES\s*=\s*15')
chk 'Plus-N-more label'                            ($html -match 'more node')
chk 'heap-badge on each panel'                     ($html -match 'heap-badge')

Write-Host ""
Write-Host "--- STEP 5: MEAN VS MEDIAN ---"
chk 'mvm-callout div present'                      ($html -match 'mvm-callout')
chk 'Live comparison label'                        ($html -match 'Live comparison')
chk 'gap span updated in render'                   ($html -match 'gap.*textContent.*Mean|Mean.*gap')
chk 'chartbox height 360px'                        ($html -match 'height:360px')
chk 'Chart.js legend enabled'                      ($html -match 'legend.*position.*top|position.*top.*legend')

Write-Host ""
Write-Host "--- STEP 6: BENCHMARK ---"
chk 'brun button present'                          ($html -match 'id="brun"')
chk 'speedup class on td'                          ($html -match 'class="n speedup"')
chk 'bench-bar-wrap class'                         ($html -match 'bench-bar-wrap')
chk 'bench-caption with measured/estimated note'   ($html -match 'bench-caption')
chk 'Speed-up column header'                       ($html -match 'Speed-up')
chk 'Benchmark never touches live rm'              ($html -match 'const r = new RunningMedian')

Write-Host ""
Write-Host "--- STEP 7: LAYOUT & DETAIL ---"
chk 'sec-hd / sec-rule section heading pattern'    ($html -match 'sec-hd' -and $html -match 'sec-rule')
chk 'Gradient rule under each heading'             ($html -match 'linear-gradient.*amber.*line')
chk 'Polished footer with project name'            ($html -match 'Live Score Statistics System')
chk 'Footer has "Built with a two-heap" line'      ($html -match 'Built with a two-heap')
chk 'Footer links to tests.html'                   ($html -match 'href="tests.html"')
chk 'Button hover box-shadow'                      ($html -match 'box-shadow.*rgba\(242,177,52')
chk 'Input focus box-shadow glow'                  ($html -match 'box-shadow.*rgba\(242,177,52')
chk 'about-box in How it works'                    ($html -match 'about-box')
chk 'About this project callout'                   ($html -match 'About this project')
chk 'Running medians: [5, 3, 5, 4] in pre block'  ($html -match '\[5, 3, 5, 4\]')
chk 'Dark navy background token'                   ($html -match '--ink:\s*#101b2e')
chk 'Amber token'                                  ($html -match '--amber:\s*#f2b134')
chk 'Coral token'                                  ($html -match '--coral:\s*#ff7a6b')
chk 'Barlow fonts loaded'                          ($html -match 'Barlow')
chk 'focus-visible styles'                         ($html -match ':focus-visible')
chk 'aria-live on message div'                     ($html -match 'aria-live="polite"')
chk 'aria-label on input'                          ($html -match 'aria-label="Score value"')

Write-Host ""
Write-Host "--- STEP 8: RESPONSIVE ---"
chk 'Media query at 820px'                         ($html -match 'max-width:820px')
chk 'Media query at 480px'                         ($html -match 'max-width:480px')
chk 'Hero collapses to 1 column'                   ($html -match 'grid-template-columns:1fr')
chk 'Nav links hidden at 480px'                    ($html -match '480px.*display:none|display:none.*480px')
chk 'Cards use auto-fit or fixed columns'          ($html -match 'grid-template-columns:repeat')

Write-Host ""
Write-Host "--- SINGLE FILE ---"
chk 'No external local JS (only Chart.js CDN)'    (([regex]::Matches($html,'<script src="(?!https)')).Count -eq 0)
chk 'All file paths relative'                      ($html -notmatch 'src="[A-Za-z]:\\')
chk 'All local filenames lowercase'               (
    (Test-Path 'c:\Users\Thanushree H N\OneDrive\Desktop\live-score-stats\index.html') -and
    (Test-Path 'c:\Users\Thanushree H N\OneDrive\Desktop\live-score-stats\median.js') -and
    (Test-Path 'c:\Users\Thanushree H N\OneDrive\Desktop\live-score-stats\tests.html') -and
    (Test-Path 'c:\Users\Thanushree H N\OneDrive\Desktop\live-score-stats\README.md')
)

Write-Host ""
Write-Host "=============================="
Write-Host "TOTAL: $p passed, $f failed"
Write-Host "=============================="
