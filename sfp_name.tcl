irscan xc7.tap 0x02

proc bus {scl sda} {
    set v [expr {(!$scl) | ((!$sda) << 1)}]
    return [expr {"0x[drscan xc7.tap 8 $v]" & 0x3}]
}

proc sda_now {scl sda} {
    bus $scl $sda
    return [expr {([bus $scl $sda] >> 1) & 1}]
}

proc i2c_start {} { bus 1 1; bus 1 0; bus 0 0 }
proc i2c_stop  {} { bus 0 0; bus 1 0; bus 1 1 }

proc i2c_write {byte} {
    for {set i 7} {$i >= 0} {incr i -1} {
        set b [expr {($byte >> $i) & 1}]
        bus 0 $b; bus 1 $b; bus 0 $b
    }
    bus 0 1
    set ack [sda_now 1 1]
    bus 0 1
    return [expr {!$ack}]
}

proc i2c_read {last} {
    set byte 0
    for {set i 0} {$i < 8} {incr i} {
        bus 0 1
        set byte [expr {($byte << 1) | [sda_now 1 1]}]
        bus 0 1
    }
    set a [expr {$last ? 1 : 0}]
    bus 0 $a; bus 1 $a; bus 0 $a
    return $byte
}

i2c_stop
i2c_start
if {![i2c_write 0xA0]} { puts "no answer from SFP module"; i2c_stop; shutdown }
i2c_write 20
i2c_start
i2c_write 0xA1
set name ""
for {set n 0} {$n < 16} {incr n} {
    append name [format %c [i2c_read [expr {$n == 15}]]]
}
i2c_stop
puts "SFP vendor: [string trim $name]"
