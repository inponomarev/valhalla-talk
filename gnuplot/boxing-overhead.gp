set title "ArrayList<Integer> vs IntArrayList"
set ylabel "Time, ms/op"
set yrange [0:*]
set xrange [0:6]

set style fill solid 1.0 border -1
set boxwidth 0.7
set grid ytics
unset key

set xtics rotate by -20
set xtics ("ArrayList\n(iterate)" 1, \
           "IntArrayList\n(iterate)" 2, \
           "ArrayList\n(populate)" 4, \
           "IntArrayList\n(populate)" 5)

set label "Iteration" at 1.5, graph -0.14 center
set label "Population" at 4.5, graph -0.14 center

$DATA << EOD
# x   value   error   color
1    0.943   0.018   0x0072B2
2    0.133   0.015   0xCC79A7
4    2.798   0.119   0x0072B2
5    0.821   0.078   0xCC79A7
EOD

plot \
    $DATA using 1:2:4 with boxes lc rgb variable, \
    ''    using 1:2:3 with yerrorbars lw 2 pt 0 lc rgb "black"
