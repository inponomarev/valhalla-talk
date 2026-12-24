set title "Memory for 1,000,000 Integers"
set ylabel "Memory, MB"
set yrange [0:45]
set xrange [0:4]

set style fill solid 1.0 border -1
set boxwidth 0.7
set grid ytics
unset key

set xtics ("ArrayList" 1, \
           "ArrayDeque" 2, \
           "LinkedList" 3)

$DATA << EOD
# x   MB   color
1   20   0x0072B2
2   20   0xE69F00
3   40   0xD55E00
EOD

plot $DATA using 1:2:3 with boxes lc rgb variable
