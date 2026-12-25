set title "Iteration over 1,000,000 elements"
set ylabel "Time, ms/op"
set yrange [0:*]
set xrange [0:4]

set style fill solid 1.0 border -1
set boxwidth 0.7
set grid ytics
unset key

set xtics ("ArrayList" 1, \
           "ArrayDeque" 2, \
           "LinkedList" 3)

$DATA << EOD
# x   value   error   color
1   1.372   0.145   0x0072B2
2   1.466   0.247   0xE69F00
3   3.036   0.130   0xD55E00
EOD

plot \
    $DATA using 1:2:4 with boxes lc rgb variable, \
    ''    using 1:2:3 with yerrorbars lw 2 pt 0 lc rgb "black"
