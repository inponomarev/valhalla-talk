# Find the data files when run from the parent folder (slide build)
set loadpath "gnuplot"

set terminal pngcairo size 1400,850 font "DejaVu Sans,18"
set termoption noenhanced

set datafile missing "NaN"

set title "getMiddle - ns/op, lower is better" \
    font "DejaVu Sans,24"

# O(1) appears flat; O(n) appears as a slope-1 straight line.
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

set key inside left top \
    font "DejaVu Sans,17" \
    samplen 2.5 \
    spacing 1.3 \
    box opaque

linked_fit(x) = k_linked*x
valrec_fit(x) = k_valrec*x

k_linked = 1.0
k_valrec = 1.0

set fit quiet nolog

fit linked_fit(x) "getMiddle.dat" using 1:4 via k_linked
fit valrec_fit(x) "getMiddle.dat" using 1:6 via k_valrec

linked_fit_label = sprintf("LinkedList O(n): y = %.2g x", k_linked)
valrec_fit_label = sprintf("ValRec O(n): y = %.2g x", k_valrec)

# ArrayList: blue, squares
set style line 1 \
    linecolor rgb "#0072B2" \
    linewidth 3 \
    pointtype 5 \
    pointsize 1.7

# LinkedList: vermillion, circles
set style line 2 \
    linecolor rgb "#D55E00" \
    linewidth 3 \
    pointtype 7 \
    pointsize 1.7

# ValRecArrayBackedList: bluish green, triangles
set style line 3 \
    linecolor rgb "#009E73" \
    linewidth 3 \
    pointtype 9 \
    pointsize 1.7

# LinkedList fit: matching colour, dashed
set style line 4 \
    linecolor rgb "#D55E00" \
    linewidth 3 \
    dashtype 2

# ValRecArrayBackedList fit: matching colour, different dash
set style line 5 \
    linecolor rgb "#009E73" \
    linewidth 3 \
    dashtype 4

plot \
    "getMiddle.dat" using 1:2:3 \
        with yerrorlines ls 1 \
        title "ArrayList", \
    "" using 1:4:5 \
        with yerrorlines ls 2 \
        title "LinkedList", \
    "" using 1:6:7 \
        with yerrorlines ls 3 \
        title "ValRecArrayBackedList", \
    linked_fit(x) \
        with lines ls 4 \
        title linked_fit_label, \
    valrec_fit(x) \
        with lines ls 5 \
        title valrec_fit_label
