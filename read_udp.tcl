irscan xc7.tap 0x02
set r [drscan xc7.tap 32 0 32 0 32 0 32 0 8 0]
set f2 0x[lindex $r 1]
set f3 0x[lindex $r 2]
set f4 0x[lindex $r 3]
set f5 0x[lindex $r 4]
echo "marker (should be 5a): [format %x [expr {$f5 >> 1}]]"
echo "link up: [expr {$f5 & 1}]"
echo "partner ability: [format %04x [expr {$f4 >> 16}]]"
echo "1 frames from transceiver: [expr {$f4 & 0xffff}]"
echo "2 arp packets: [expr {$f3 >> 16}]"
echo "3 ip packets: [expr {$f3 & 0xffff}]"
echo "4 udp packets: [expr {$f2 >> 16}]"
echo "5 port 8080 packets: [expr {$f2 & 0xffff}]"
echo "receive code errors: [expr 0x[lindex $r 0]]"
