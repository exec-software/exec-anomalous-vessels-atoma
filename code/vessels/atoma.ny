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
