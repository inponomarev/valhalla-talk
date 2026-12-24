set title "Memory for 1,000,000 Integers"
set ylabel "Memory, MB"
set yrange [0:45]
set xrange [0:4]

set style fill solid 0.8 border -1
set boxwidth 0.7
set grid ytics
unset key

set xtics ("ArrayList" 1, \
           "ArrayDeque" 2, \
           "LinkedList" 3)

$DATA << EOD
# x   MB
1   20
2   20
3   40
EOD

plot $DATA using 1:2 with boxes
