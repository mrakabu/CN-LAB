# Simulator
set ns [new Simulator]

# Trace files
set nt [open prog6.tr w]
$ns trace-all $nt

set na [open prog6.nam w]
$ns namtrace-all-wireless $na 500 500

# Topology
set topo [new Topography]
$topo load_flatgrid 500 500

# Wireless Node Configuration
$ns node-config  -adhocRouting DSDV \
                 -llType LL \
                 -macType Mac/802_11 \
                 -ifqType Queue/DropTail \
                 -ifqLen 50 \
                 -antType Antenna/OmniAntenna \
                 -propType Propagation/TwoRayGround \
                 -phyType Phy/WirelessPhy \
                 -channelType Channel/WirelessChannel \
                 -topoInstance $topo \
                 -agentTrace ON \
                 -routerTrace ON

# Number of nodes
set val(nn) 6

# Create nodes
for {set i 0} {$i < $val(nn)} {incr i} {
    set n($i) [$ns node]
}

# Initial Positions
for {set i 0} {$i < $val(nn)} {incr i} {
    $n($i) set X_ [expr rand()*500]
    $n($i) set Y_ [expr rand()*500]
    $n($i) set Z_ 0.0
}

# Random Waypoint Mobility for each node
for {set i 0} {$i < $val(nn)} {incr i} {
    set x [expr rand()*500]
    set y [expr rand()*500]
    set s [expr 2 + int(rand()*20)] ;# speed between 2–20 m/s
    $ns at 0.0 "$n($i) setdest $x $y $s"
}

# TCP communication for performance check
set tcp [new Agent/TCP]
$ns attach-agent $n(0) $tcp

set sink [new Agent/TCPSink]
$ns attach-agent $n(5) $sink

$ns connect $tcp $sink

set cbr [new Application/Traffic/CBR]
$cbr set packetSize_ 200
$cbr set rate_ 1Mb
$cbr attach-agent $tcp

# Start & stop times
$ns at 1.0 "$cbr start"
$ns at 10.0 "$cbr stop"

# FINISH Procedure
proc End {} {
    global ns nt na
    $ns flush-trace
    close $nt
    close $na
    exec nam prog6.nam &
    exit 0
}

$ns at 12.0 "End"

# Run the simulation
$ns run
