#Create Simulator 
set ns [new Simulator]

#Use colors to differentiate traffic 
$ns color 1 Blue
$ns color 2 Red

#Open trace files 
set ntrace [open prog2.tr w]
$ns trace-all $ntrace

set namfile [open prog2.nam w]
$ns namtrace-all $namfile

#Finish Procedure 
proc Finish {} {
    global ns ntrace namfile
    $ns flush-trace
    close $ntrace
    close $namfile
    exec nam prog2.nam &
    puts "The number of ping packets dropped are: "
    exec grep "^d" prog2.tr | cut -d " " -f 5 | grep -c "ping" &
    exit 0
}

#Create 6 nodes
for {set i 0} {$i < 6} {incr i} {
    set n($i) [$ns node]
}

#Connect nodes linearly
for {set j 0} {$j < 5} {incr j} {
    $ns duplex-link $n($j) $n([expr $j+1]) 0.1Mb 10ms DropTail
}

#Define ping agent receive function
Agent/Ping instproc recv {from rtt} {
    $self instvar node_
    puts "Node [$node_ id] received ping reply from $from with RTT $rtt ms"
}

#Ping agents on Node 0 and Node 5
set p0 [new Agent/Ping]
$p0 set class_ 1
$ns attach-agent $n(0) $p0

set p1 [new Agent/Ping]
$p1 set class_ 1
$ns attach-agent $n(5) $p1

$ns connect $p0 $p1

#Queue size reduced to force packet drops
$ns queue-limit $n(2) $n(3) 2

#Create congestion using CBR traffic
set tcp0 [new Agent/TCP]
$tcp0 set class_ 2
$ns attach-agent $n(2) $tcp0

set sink0 [new Agent/TCPSink]
$ns attach-agent $n(4) $sink0

$ns connect $tcp0 $sink0

set cbr0 [new Application/Traffic/CBR]
$cbr0 set packetSize_ 500
$cbr0 set rate_ 1Mb
$cbr0 attach-agent $tcp0

#Schedule events
$ns at 0.2 "$p0 send"
$ns at 0.4 "$p1 send"
$ns at 0.4 "$cbr0 start"
$ns at 0.8 "$p0 send"
$ns at 1.0 "$p1 send"
$ns at 1.2 "$cbr0 stop"
$ns at 1.4 "$p0 send"
$ns at 1.6 "$p1 send"
$ns at 1.8 "Finish"

#Run simulation 
$ns run
