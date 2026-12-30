irscan xc7.tap 0x02
set r [drscan xc7.tap 32 0 32 0 8 0]
set payload [lindex $r 0]
set mid [expr 0x[lindex $r 1]]
set top [expr 0x[lindex $r 2]]
echo "payload bytes: $payload"
echo "payload length: [expr $mid & 0xffff]"
echo "packets received: [expr $mid >> 16]"
echo "link up: [expr $top & 1]"
echo "marker (should be 5a): [format %x [expr $top >> 1]]"
