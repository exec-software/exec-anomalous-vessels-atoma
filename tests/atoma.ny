# Copyright (C) MMVIII - MMXXVI Execute Software.  All rights reserved.
# SPDX-License-Identifier: MIT
#
# The identity and the connection state decision, without a host, a model or
# a profile. Every refusal is checked separately so that a change which makes
# one of them pass for the wrong reason still fails here.
module tests.atoma

import nil.std.core
import nil.std.io
import vessels.atoma

fn require(ok: bool, reason: text)
  if not ok then panic(reason) end if
end fn

let state_read = exec_anomalous_vessels_atoma_service_state_read
let update = exec_anomalous_vessels_atoma_service_update
let offline = exec_anomalous_vessels_atoma_offline_state
let read_only = exec_anomalous_vessels_atoma_read_only_state
let ready = exec_anomalous_vessels_atoma_ready_state

fn identity()
  require(exec_anomalous_vessels_atoma_id() == "atoma", "default agent ID")
  require(exec_anomalous_vessels_atoma_name() == "Atoma", "default agent name")
  require(exec_anomalous_vessels_atoma_offline() == "No agent host connected", "offline status")
end fn

fn grants()
  # Both grants present is the only ready state. State read alone is usable
  # for history and must not be presented as a usable connection.
  require(exec_anomalous_vessels_atoma_state(1, state_read + update, 7, 7) == ready, "both grants")
  require(exec_anomalous_vessels_atoma_state(1, state_read, 7, 7) == read_only, "read only")
  require(exec_anomalous_vessels_atoma_state(1, update, 7, 7) == offline, "update without read")
  require(exec_anomalous_vessels_atoma_state(1, 0, 7, 7) == offline, "no grants")
  # An unrelated grant bit must not substitute for either required service.
  require(exec_anomalous_vessels_atoma_state(1, 4, 7, 7) == offline, "unrelated grant")
  require(exec_anomalous_vessels_atoma_state(1, state_read + 4, 7, 7) == read_only, "extra grant")
end fn

fn freshness()
  # A reply observed under a different incarnation than the desktop holds is
  # stale, and a host that published no generation is never a connection.
  require(exec_anomalous_vessels_atoma_state(1, state_read + update, 6, 7) == offline, "stale reply")
  require(exec_anomalous_vessels_atoma_state(1, state_read + update, 7, 6) == offline, "stale held")
  require(exec_anomalous_vessels_atoma_state(1, state_read + update, 0, 0) == offline, "no generation")
end fn

fn answered()
  # Only one complete, current reply counts. Absence and any other count are
  # both refused rather than treated as a connection.
  require(exec_anomalous_vessels_atoma_state(0, state_read + update, 7, 7) == offline, "no reply")
  require(exec_anomalous_vessels_atoma_state(2, state_read + update, 7, 7) == offline, "two replies")
end fn

fn bounds()
  # Every word is an unsigned 32-bit observation. Out-of-range words are
  # refused instead of being masked into something plausible.
  require(exec_anomalous_vessels_atoma_state(-1, state_read + update, 7, 7) == offline, "negative answered")
  require(exec_anomalous_vessels_atoma_state(1, -1, 7, 7) == offline, "negative services")
  require(exec_anomalous_vessels_atoma_state(1, state_read + update, -1, 7) == offline, "negative generation")
  require(exec_anomalous_vessels_atoma_state(1, state_read + update, 7, -1) == offline, "negative held")
  require(exec_anomalous_vessels_atoma_state(1, state_read + update, 4294967296, 4294967296) == offline, "generation above range")
  require(exec_anomalous_vessels_atoma_state(1, 4294967296, 7, 7) == offline, "services above range")
  # The largest in-range generation is still a connection.
  require(exec_anomalous_vessels_atoma_state(1, state_read + update, 4294967295, 4294967295) == ready, "largest generation")
end fn

fn messages()
  require(exec_anomalous_vessels_atoma_state_message(ready) == "Connected", "ready message")
  require(exec_anomalous_vessels_atoma_state_message(read_only) == "Connected for history only", "read only message")
  # Offline and any unknown state share the published offline line, so the
  # desktop cannot show an empty panel for a state it does not recognize.
  require(exec_anomalous_vessels_atoma_state_message(offline) == exec_anomalous_vessels_atoma_offline(), "offline message")
  require(exec_anomalous_vessels_atoma_state_message(99) == exec_anomalous_vessels_atoma_offline(), "unknown message")
  require(exec_anomalous_vessels_atoma_state_message(-1) == exec_anomalous_vessels_atoma_offline(), "negative message")
end fn

fn main() -> i32
  identity()
  grants()
  freshness()
  answered()
  bounds()
  messages()
  println("Atoma identity and connection state verified")
  return 0
end fn
