# Copyright (C) MMVIII - MMXXVI Execute Software.  All rights reserved.
# SPDX-License-Identifier: MIT
# Host verification entry. Anomalous links the vessels.atoma module directly.
module vessels_atoma_host
import vessels.atoma
import nil.std.core
import nil.std.io

fn main() -> i32
    if exec_anomalous_vessels_atoma_id() != "atoma" then panic("default agent ID") end if
    if exec_anomalous_vessels_atoma_name() != "Atoma" then panic("default agent name") end if
    if exec_anomalous_vessels_atoma_offline() != "No agent host connected" then panic("offline status") end if
    println("Atoma identity and offline status verified")
    return 0
end fn
