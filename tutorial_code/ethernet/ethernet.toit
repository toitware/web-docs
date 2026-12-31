import gpio
import net.ethernet
import esp32.net.ethernet as esp32

main:
  // Power on the Ethernet PHY (Olimex ESP32-POE uses GPIO 12).
  power := gpio.Pin --output 12
  power.set 1

  provider := esp32.EthernetServiceProvider.mac-esp32
      --phy-chip=esp32.PHY-CHIP-LAN8720
      --phy-address=0
      --mac-mdc=23
      --mac-mdio=18
      --mac-clock-out=17
  provider.install

  network := ethernet.open
  try:
    print "Connected with IP: $network.address"
  finally:
    network.close
    provider.uninstall
    power.close
