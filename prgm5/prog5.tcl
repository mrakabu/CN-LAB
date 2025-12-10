# GSM Parameters
set bwDL(gsm) 9600
set bwUL(gsm) 9600
set propDL(gsm) .500
set propUL(gsm) .500
set buf(gsm) 10

#Simulator
set ns [new Simulator]

#Trace file
set nt [open prog5.tr w]
$ns trace-all $nt

#Node creation
set nodes(c1) [$ns node]
set nodes(ms) [$ns node]
set nodes(bs1) [$ns node]
set nodes(bs2) [$ns node]
set nodes(c2) [$ns node]

#Topology
proc cell_topo {} {
    global ns nodes
    $ns duplex-link $nodes(c1) $nodes(bs1) 3Mbps 10ms DropTail
    $ns duplex-link $nodes(bs1) $nodes(ms) 1 1 RED
    $ns duplex-link $nodes(ms) $nodes(bs2) 1 1 RED
    $ns duplex-link $nodes(bs2) $nodes(c2) 3Mbps 50ms DropTail
}

#Call the topology creator
cell_topo

#Set GSM uplink & downlink bandwidth
$ns bandwidth $nodes(bs1) $nodes(ms) $bwDL(gsm) simplex
$ns bandwidth $nodes(ms) $nodes(bs1) $bwUL(gsm) simplex
$ns bandwidth $nodes(bs2) $nodes(ms) $bwDL(gsm) simplex
$ns bandwidth $nodes(ms) $nodes(bs2) $bwUL(gsm) simplex

#Propagation delays (GSM has high delay)
$ns delay $nodes(bs1) $nodes(ms) $propDL(gsm) simplex
$ns delay $nodes(ms) $nodes(bs1) $propUL(gsm) simplex
$ns delay $nodes(bs2) $nodes(ms) $propDL(gsm) simplex
$ns delay $nodes(ms) $nodes(bs2) $propUL(gsm) simplex

#Queue limits
$ns queue-limit $nodes(bs1) $nodes(ms) $buf(gsm)
$ns queue-limit $nodes(ms) $nodes(bs1) $buf(gsm)
$ns queue-limit $nodes(bs2) $nodes(ms) $buf(gsm)
$ns queue-limit $nodes(ms) $nodes(bs2) $buf(gsm)

#Delay elements
$ns insert-delayer $nodes(ms) $nodes(bs1) [new Delayer]
$ns insert-delayer $nodes(bs1) $nodes(ms) [new Delayer]
$ns insert-delayer $nodes(ms) $nodes(bs2) [new Delayer]
$ns insert-delayer $nodes(bs2) $nodes(ms) [new Delayer]

#TCP + FTP setup
set tcp [new Agent/TCP]
$ns attach-agent $nodes(c1) $tcp

set sink [new Agent/TCPSink]
$ns attach-agent $nodes(c2) $sink

set ftp [new Application/FTP]
$ftp attach-agent $tcp

$ns connect $tcp $sink

#End Procedure
proc End {} {
    global ns nt
    $ns flush-trace
    close $nt
    exec awk -f prog5.awk prog5.tr &
    exec xgraph -P -bar -x TIME -y DATA gsm.xg &
    exit 0
}

#Start simulation
$ns at 0.0 "$ftp start"
$ns at 10.0 "End"

#Run simulator
$ns run
