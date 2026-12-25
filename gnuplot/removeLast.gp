# Find the data files when run from the parent folder (slide build)
set loadpath "gnuplot"

set terminal pngcairo size 1400,850 font "DejaVu Sans,18"
set termoption noenhanced

set datafile missing "NaN"

set title "removeLast - ns/op, lower is better" \
    font "DejaVu Sans,24"

# List sizes span several orders of magnitude,
# but operation times are essentially constant.
set logscale x
unset logscale y

set xrange [10:1000000]
set yrange [0:6]

set format x "%.0s%c"

set xtics nomirror font "DejaVu Sans,17"
set ytics nomirror font "DejaVu Sans,17"

set border 3 linewidth 2
set grid xtics ytics back lc rgb "#b8b8b8" lw 1

set xlabel "list size (elements, log scale)" \
    font "DejaVu Sans,20"

set ylabel "ns/op" \
    font "DejaVu Sans,20"

# Legend inside the plot.
# The explicit y range leaves enough room above the measurements.
set key inside left top \
    font "DejaVu Sans,17" \
    samplen 2.5 \
    spacing 1.3 \
    box opaque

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

plot \
    "removeLast.dat" using 1:2:3 \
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
        title "ValRecArrayBackedList"
