irscan xc7.tap 0x02
drscan xc7.tap 32 [expr {$rx | ($tx << 1)}] 32 0 32 0 32 0 8 0xa5
echo "rx polarity: $rx  tx polarity: $tx"
