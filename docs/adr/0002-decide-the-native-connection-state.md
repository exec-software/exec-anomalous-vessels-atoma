# ADR 0002 — Decide the native connection state

- Status: Accepted for the state decision; no transport is adopted here
- Date: 2026-12-29
- Follows: [ADR 0001](0001-publish-the-native-atoma-identity.md)

## Context

[ADR 0001](0001-publish-the-native-atoma-identity.md) published a stable ID, a
display name and one offline line, and left native agent transport, service
supervision and native rite dispatch open. The desktop shows that offline line
from a constant, so the panel asserts "No agent host connected" whether or not
a host is there. It cannot say anything else, and nothing it shows depends on
an observation.

The Anomalous guest this module is linked into is a freestanding kernel with a
framebuffer, input and a UART. It has no network stack, so this module cannot
reach a Remote Workspace listener and must not pretend to. Whatever transport
arrives, something outside this module will observe a host and something inside
it has to decide what the desktop may show.

Those are separate problems, and the second one can be settled and tested now.

## Decision

Decide the connection state here, and perform no I/O.

A collector verifies the host reply's framing and freshness, then passes
redacted, unsigned, little-endian words. This module validates them and returns
one of three states: offline, read-only, or ready. This follows
[`vesper.edid`](https://github.com/exec-software/exec-anomalous-vesper-edid),
where a collector checks the EDID header and checksum before passing four words
to a pure function that returns a packed value or zero. A vessel module linked
into a freestanding guest cannot allocate or call out, so being a total
function over observed words is what makes it legal there, not a style
preference.

Zero always means no agent host. A malformed, stale or unrecognized observation
presents as offline and never as a connection, so a reader who cannot be
believed is reported as absent rather than trusted.

The granted services are named for services the kernel already defines:
reading conversation state, and updating it. A host that can be read but not
updated is **read-only** — reachable without being usable. That distinction is
worth telling a person instead of hiding it behind the single offline line, and
it falls out of the grant check rather than needing its own probe.

Staleness is a generation equality check, not a timestamp. The caller passes
the incarnation the reply was observed under and the one the desktop still
holds, and they must match. A host that has published no generation is never a
connection.

The three published functions from ADR 0001 are unchanged, and
`exec_anomalous_vessels_atoma_state_message` returns the ADR 0001 offline line
for offline and for every unknown state, so a state this module does not
recognize still renders a sentence rather than an empty panel.

## Tradeoffs

Deciding the state before a transport exists risks fixing the wrong inputs. The
inputs chosen are the facts any transport must establish regardless of framing —
whether one complete current reply arrived, which services were granted, and
under which incarnation — so they are not a commitment to a wire format. A
transport that cannot supply them would not be able to establish a conversation
either.

Three states is fewer than a transport will eventually want; cancellation,
streaming and queue depth are not represented. Adding a state is additive and
cheap, and inventing states with nothing to set them is not.

The desktop still shows the offline line today, because nothing yet observes a
host. That is the honest result: this record removes the hard-coded assertion
and leaves the panel telling the truth about an absent host.

## Verification

`scripts/atoma.sh tests` builds `tests/atoma.ny` against the module and checks
grants, freshness, reply count, 32-bit bounds and every message, including the
largest in-range generation and the refusal of an unrelated grant bit.
`scripts/atoma.sh verify` still runs the ADR 0001 entry unchanged.

Each refusal is asserted separately so a change that makes one pass for the
wrong reason still fails. This was checked by mutation rather than assumed:
removing the generation equality check, the reply-count check, the state-read
grant check and the negative-word check, widening the upper bound by one, and
returning ready where read-only belongs were each introduced in turn, and each
was caught by its own assertion.
