import gpio
import esp32.net.ethernet as esp32

// Keep the PHY power pin active for the lifetime of the provider container.
power/gpio.Pin? := null

main:
  power = gpio.Pin --output 12
  power.set 1

  provider := esp32.EthernetServiceProvider.mac-esp32
      --phy-chip=esp32.PHY-CHIP-LAN8720
      --phy-address=0
      --mac-mdc=23
      --mac-mdio=18
      --mac-clock-out=17
  provider.install
