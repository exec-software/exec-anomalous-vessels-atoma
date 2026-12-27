# ADR 0001 — Publish the native Atoma identity

- Status: Accepted for the pre-alpha identity and offline presentation
- Date: 2026-12-27

## Context

The native Anomalous desktop needs a default agent identity before it has an
authenticated agent transport. Antimatter already hosts Atoma conversations,
configured model routes, and paired devices. The native desktop also needs to
show whether those facilities are reachable without assuming the user has a
model or service installed.

## Decision

Package the public identity in `exec-anomalous-vessels-atoma`, independently
versioned and mounted by Anomalous at `vessels/atoma`. The freestanding
`vessels.atoma` Ny module exposes the stable ID `atoma`, display name `Atoma`,
and offline status `No agent host connected`. Oculus can link it without any
runtime I/O or configuration. The host test entry sits outside the module.

One configured Atoma Host owns the conversation. A future native connection
will obtain availability from authenticated host state. Any operation on an
Anomalous object will go through Anomalous's principal, attendance, capability,
and approval checks.

## Tradeoffs

A separate package gives the desktop an exact source revision and lets the
agent component evolve on its own release cadence. The initial module has no
outbound effects and provides a useful status without a backend. Native
prompt delivery, supervision, streaming, cancellation, and governed rite
dispatch each need an integration proof before they can ship.

## Verification

Build and run the host verification entry using the commands in the public
[readme](../../readme.md). Anomalous qualifies the consumed revision by
building the native desktop and activating the Atoma surface in the guest.
