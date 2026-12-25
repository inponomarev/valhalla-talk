# Find the data files when run from the parent folder (slide build)
set loadpath "gnuplot"

set terminal pngcairo size 1400,850 font "DejaVu Sans,18"
set termoption noenhanced

set datafile missing "NaN"

set title "removeMiddle - ns/op, lower is better" \
    font "DejaVu Sans,24"

set logscale x
set logscale y

set xrange [10:1000000]
set yrange [*:*]

set format x "%.0s%c"
set format y "%.0s%c"

set xtics nomirror font "DejaVu Sans,17"
set ytics nomirror font "DejaVu Sans,17"

set border 3 linewidth 2
set grid xtics ytics back lc rgb "#b8b8b8" lw 1

set xlabel "list size (elements, log scale)" \
    font "DejaVu Sans,20"

set ylabel "ns/op (log scale)" \
    font "DejaVu Sans,20"

# Legend inside the otherwise-empty top-left part of the plot
set key inside left top \
    font "DejaVu Sans,17" \
    samplen 2.5 \
    spacing 1.3 \
    box opaque

f(x) = k*x
k = 0.04

set fit quiet nolog
fit f(x) "removeMiddle.dat" using 1:2 via k

fit_label = sprintf("ArrayList O(n) fit: y = %.2g x", k)

# LinkedList: vermillion, circles
set style line 1 \
    linecolor rgb "#D55E00" \
    linewidth 3 \
    pointtype 7 \
    pointsize 1.7

# ArrayList: blue, squares
set style line 2 \
    linecolor rgb "#0072B2" \
    linewidth 3 \
    pointtype 5 \
    pointsize 1.7

# ValRecArrayBackedList: bluish green, triangles
set style line 3 \
    linecolor rgb "#009E73" \
    linewidth 3 \
    pointtype 9 \
    pointsize 1.7

# ArrayList theoretical/empirical O(n) fit:
# same colour as ArrayList, but dashed and without markers
set style line 4 \
    linecolor rgb "#0072B2" \
    linewidth 3 \
    dashtype 2

plot \
    "removeMiddle.dat" using 1:4:5 \
        with yerrorlines ls 1 \
        title "LinkedList", \
    "" using 1:2:3 \
        with yerrorlines ls 2 \
        title "ArrayList", \
    "" using 1:6:7 \
        with yerrorlines ls 3 \
        title "ValRecArrayBackedList", \
    f(x) \
        with lines ls 4 \
        title fit_label
