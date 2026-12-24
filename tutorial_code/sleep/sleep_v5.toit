// Copyright (C) 2023 Toitware ApS.
// Use of this source code is governed by a Zero-Clause BSD license that can
// be found in the LICENSE_BSD0 file.

import esp32

SLEEP-TIME ::= Duration --m=10

main:
  catch --trace:
    with-timeout --ms=30_000:
      measure-and-send
  esp32.deep-sleep SLEEP-TIME

measure-and-send:
  // Read the sensor, connect to the server, and send the value.
