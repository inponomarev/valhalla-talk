# Find the data files when run from the parent folder (slide build)
set loadpath "gnuplot"

set terminal pngcairo size 1400,850 enhanced font "Arial,20"

set datafile separator comma
set datafile missing ""

set xdata time
set timefmt "%Y-%m-%d"
set format x "%Y"

set yrange [0:*]

set xlabel "Year"
set ylabel "TIOBE index (%)"

# More visible grid
set grid xtics ytics linewidth 1.5 linecolor black


set key top right

set label 1 "Data: TIOBE Index — https://www.tiobe.com/tiobe-index/" \
    at graph 0.02,0.96 font ",15" front

# Colourblind-friendly palette, solid lines
set style line 1 lc rgb "#000000" lw 3
set style line 2 lc rgb "#0072B2" lw 3
set style line 3 lc rgb "#D55E00" lw 3
set style line 4 lc rgb "#009E73" lw 3

plot "tiobe-4-wide.csv" using 1:2 \
        with lines linestyle 1 title "C", \
     "" using 1:3 \
        with lines linestyle 2 title "C#", \
     "" using 1:4 \
        with lines linestyle 3 title "Java", \
     "" using 1:5 \
        with lines linestyle 4 title "Rust"
