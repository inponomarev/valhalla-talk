set xdata time
set timefmt "%Y-%m-%d"
set format x "%Y"

set xrange ["1970-01-01":"2028-12-31"]
set yrange [-1.45:1.45]

unset key

unset border

set xtics \
    ("1970" "1970-01-01", \
     "1975" "1975-01-01", \
     "1980" "1980-01-01", \
     "1985" "1985-01-01", \
     "1990" "1990-01-01", \
     "1995" "1995-01-01", \
     "2000" "2000-01-01", \
     "2005" "2005-01-01", \
     "2010" "2010-01-01", \
     "2015" "2015-01-01", \
     "2020" "2020-01-01", \
     "2025" "2025-01-01")

set grid xtics
set tics nomirror out
set zeroaxis linewidth 2

set xlabel "Year" font ",18"

unset ytics
unset ylabel

$timeline << EOD
1972-01-01   0.72    1.02   "C"                     0.84    "1972"
1985-10-01   0.72    1.02   "C++"                   0.84    "Oct 1985"
1995-05-23   -0.72    -1.02   "Java"                -0.84    "23 May 1995"
2000-07-01  -0.72   -1.02   "C#"                   -0.84    "Jul 2000"
2012-01-20   0.72    1.02   "Rust"                   0.84    "20 Jan 2012"
2027-03-23  -0.72   -1.02   "Java 28"               -0.84    "23 Mar 2027"
EOD

plot \
    $timeline using 1:2 with impulses linewidth 1.5 linecolor rgb "#000000" notitle, \
    $timeline using 1:2 with points pointtype 7 pointsize 1 linecolor rgb "#000000" notitle, \
    $timeline using 1:3:4 with labels center font ",18" notitle, \
    $timeline using 1:5:6 with labels center font ",14" notitle
