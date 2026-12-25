# Find the data files when run from the parent folder (slide build)
set loadpath "gnuplot"

set terminal pngcairo size 1400,850 font "DejaVu Sans,18"
set termoption noenhanced

set datafile missing "NaN"

set title "iterate - ns/op, lower is better" \
    font "DejaVu Sans,24"

# Both axes span several orders of magnitude.
# On log-log axes, linear O(n) growth appears as a straight line.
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

# Legend inside the plot; if it feels too crowded on your slide,
# move it outside right center.
set key inside left top \
    font "DejaVu Sans,15" \
    samplen 2.5 \
    spacing 1.15 \
    box opaque

arraylist_fit(x) = k_arraylist*x
arraydeque_fit(x) = k_arraydeque*x
linkedlist_fit(x) = k_linkedlist*x
valrec_fit(x)    = k_valrec*x

k_arraylist  = 0.1
k_arraydeque = 0.1
k_linkedlist = 1.0
k_valrec     = 1.0

set fit quiet nolog

fit arraylist_fit(x) "iterate.dat" using 1:2 via k_arraylist
fit arraydeque_fit(x) "iterate.dat" using 1:4 via k_arraydeque
fit linkedlist_fit(x) "iterate.dat" using 1:6 via k_linkedlist
fit valrec_fit(x)    "iterate.dat" using 1:8 via k_valrec

arraylist_fit_label  = sprintf("ArrayList O(n): y = %.2g x", k_arraylist)
arraydeque_fit_label = sprintf("ArrayDeque O(n): y = %.2g x", k_arraydeque)
linkedlist_fit_label = sprintf("LinkedList O(n): y = %.2g x", k_linkedlist)
valrec_fit_label     = sprintf("ValRec O(n): y = %.2g x", k_valrec)

# ArrayList: blue, squares
set style line 1 \
    linecolor rgb "#0072B2" \
    linewidth 3 \
    pointtype 5 \
    pointsize 1.7

# ArrayDeque: orange, diamonds
set style line 2 \
    linecolor rgb "#E69F00" \
    linewidth 3 \
    pointtype 13 \
    pointsize 1.7

# LinkedList: vermillion, circles
set style line 3 \
    linecolor rgb "#D55E00" \
    linewidth 3 \
    pointtype 7 \
    pointsize 1.7

# ValRecArrayBackedList: bluish green, triangles
set style line 4 \
    linecolor rgb "#009E73" \
    linewidth 3 \
    pointtype 9 \
    pointsize 1.7

# Fit lines: same colours, different dash patterns
set style line 5 \
    linecolor rgb "#0072B2" \
    linewidth 3 \
    dashtype 2

set style line 6 \
    linecolor rgb "#E69F00" \
    linewidth 3 \
    dashtype 3

set style line 7 \
    linecolor rgb "#D55E00" \
    linewidth 3 \
    dashtype 4

set style line 8 \
    linecolor rgb "#009E73" \
    linewidth 3 \
    dashtype 5

plot \
    "iterate.dat" using 1:2:3 \
        with yerrorlines ls 1 \
        title "ArrayList", \
    "" using 1:4:5 \
        with yerrorlines ls 2 \
        title "ArrayDeque", \
    "" using 1:6:7 \
        with yerrorlines ls 3 \
        title "LinkedList", \
    "" using 1:8:9 \
        with yerrorlines ls 4 \
        title "ValRecArrayBackedList", \
    arraylist_fit(x) \
        with lines ls 5 \
        title arraylist_fit_label, \
    arraydeque_fit(x) \
        with lines ls 6 \
        title arraydeque_fit_label, \
    linkedlist_fit(x) \
        with lines ls 7 \
        title linkedlist_fit_label, \
    valrec_fit(x) \
        with lines ls 8 \
        title valrec_fit_label
