import net
import net.ethernet

main:
  network := ethernet.open
  try:
    use network
  finally:
    network.close

use network/net.Client:
  print "Connected with IP: $network.address"
