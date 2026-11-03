// Copyright (C) 2026 Toit contributors.
// Use of this source code is governed by a Zero-Clause BSD license that can
// be found in the LICENSE_BSD0 file.

import gpio

main:
  led := gpio.Pin 47 --output
  while true:
    led.set 1
    sleep --ms=500
    led.set 0
    sleep --ms=500
