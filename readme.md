# Atoma for Anomalous

Atoma is the default agent in [Anomalous](https://github.com/exec-software/exec-anomalous).
This package gives the native desktop a stable agent ID, its display name, and
the status to show when the desktop has no agent host. Anomalous mounts the
package at `vessels/atoma` and links the Ny module into Oculus.

**Status: pre-alpha (`v1-rc.2`).** The module supplies identity, the
connection-state decision, and offline presentation. Native agent transport,
service supervision, and native rite dispatch are open. A configured Atoma Host
in [Antimatter](https://github.com/exec-software/exec-antimatter) owns its
existing chat history, model routes, and paired devices. Anomalous will mediate
native actions through its own capability and approval system.

The module performs no I/O. A collector observes a host and passes redacted,
unsigned words; `exec_anomalous_vessels_atoma_state` validates them and returns
offline, read-only or ready, and zero always means no agent host. Nothing
observes a host yet, so the desktop still shows the offline line — it is now
reporting an absent host rather than asserting a constant. See
[ADR 0002](docs/adr/0002-decide-the-native-connection-state.md).

## Verify the package

Use the NIL SDK selected by the Anomalous checkout. Set `NIL_SDK` to the
directory containing `nilbuild` and `nilcompiler`.

```sh
sh setup.sh --name atoma
.execute/djinn.an inspect
.execute/djinn.an audit
"$NIL_SDK/nilbuild" check --project nil.project.nildata --sdk "$NIL_SDK"
"$NIL_SDK/nilbuild" run --project nil.project.nildata --sdk "$NIL_SDK"
```

The host verification entry checks the public Ny exports and prints
`Atoma identity and offline status verified`. It runs without a model, paired
device, or personal profile. For the package boundary and acceptance gates,
see [ADR 0001](docs/adr/0001-publish-the-native-atoma-identity.md).

Run the checks with `NIL_SDK` set to the directory holding `nilcompiler`,
`nilinterpreter` and `nilstd/`.

```sh
scripts/atoma.sh verify
scripts/atoma.sh tests
```

`tests` covers the connection-state decision: the grant combinations, stale and
absent generations, the reply count, the 32-bit word bounds and every message.

## License and support

[MIT License](license) · [Contributors](contributors.md) · [Notice](notice.md)

Support Execute Software on [Ko-fi](https://ko-fi.com/execsoftware).
