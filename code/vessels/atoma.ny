# Copyright (C) MMVIII - MMXXVI Execute Software.  All rights reserved.
# SPDX-License-Identifier: MIT
module vessels.atoma

pub fn exec_anomalous_vessels_atoma_name() -> text
    return "Atoma"
end fn

pub fn exec_anomalous_vessels_atoma_id() -> text
    return "atoma"
end fn

# Native presentation stays offline until an authenticated host is available.
pub fn exec_anomalous_vessels_atoma_offline() -> text
    return "No agent host connected"
end fn

# Connection state.
#
# A collector verifies the host reply's framing and freshness before passing
# redacted, unsigned, little-endian words. This module performs no I/O and
# decides only what the desktop may show. Zero always means no agent host,
# so a malformed, stale or unrecognized observation presents as offline and
# never as a connection.
#
# The service words name grants the kernel already defines for a conversation:
# reading conversation state, and updating it. A host that can be read but not
# updated is reachable without being usable, which is worth telling a person
# rather than hiding behind a single offline string.
pub const exec_anomalous_vessels_atoma_service_state_read: i64 = 1
pub const exec_anomalous_vessels_atoma_service_update: i64 = 2

pub const exec_anomalous_vessels_atoma_offline_state: i64 = 0
pub const exec_anomalous_vessels_atoma_read_only_state: i64 = 1
pub const exec_anomalous_vessels_atoma_ready_state: i64 = 2

fn exec_anomalous_vessels_atoma_word(value: i64) -> i64
  if value < 0 then return 0 end if
  if value > 4294967295 then return 0 end if
  return 1
end fn

# answered is 1 when the collector received one complete, current reply.
# services carries the granted conversation services.
# generation is the host incarnation the reply was observed under, which must
# match the incarnation the desktop still holds. A generation of zero is never
# a connection, so a host that has not published one cannot be shown as ready.
pub fn exec_anomalous_vessels_atoma_state(
  answered: i64, services: i64, generation: i64, held: i64
) -> i64
  if exec_anomalous_vessels_atoma_word(answered) == 0 then return 0 end if
  if exec_anomalous_vessels_atoma_word(services) == 0 then return 0 end if
  if exec_anomalous_vessels_atoma_word(generation) == 0 then return 0 end if
  if exec_anomalous_vessels_atoma_word(held) == 0 then return 0 end if
  if answered != 1 then return 0 end if
  if generation == 0 then return 0 end if
  if generation != held then return 0 end if
  if (services & exec_anomalous_vessels_atoma_service_state_read) == 0 then return 0 end if
  if (services & exec_anomalous_vessels_atoma_service_update) == 0 then
    return exec_anomalous_vessels_atoma_read_only_state
  end if
  return exec_anomalous_vessels_atoma_ready_state
end fn

# The one line the desktop shows for a state. An unknown state is offline.
pub fn exec_anomalous_vessels_atoma_state_message(state: i64) -> text
  if state == exec_anomalous_vessels_atoma_ready_state then return "Connected" end if
  if state == exec_anomalous_vessels_atoma_read_only_state then
    return "Connected for history only"
  end if
  return exec_anomalous_vessels_atoma_offline()
end fn
