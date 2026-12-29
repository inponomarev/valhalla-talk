set title "Penalty points (lower is better)"
set ylabel "Points"
set yrange [0:3]
set xrange [0:4]

set style fill solid 1.0 border -1
set boxwidth 0.7
set grid ytics
unset key

set xtics ("ArrayList" 1, \
           "ArrayDeque" 2, \
           "LinkedList" 3)

$DATA << EOD
# x   points   color
1   2.5   0x0072B2
2   2     0xE69F00
3   1     0xD55E00
EOD

plot $DATA using 1:2:3 with boxes lc rgb variable
