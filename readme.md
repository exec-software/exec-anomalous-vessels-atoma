# Atoma for Anomalous

Atoma is the default agent in [Anomalous](https://github.com/exec-software/exec-anomalous).
This package gives the native desktop a stable agent ID, its display name, and
the status to show when the desktop has no agent host. Anomalous mounts the
package at `vessels/atoma` and links the Ny module into Oculus.

**Status: pre-alpha (`v1-rc.1`).** The module supplies identity and offline
presentation. Native agent transport, service supervision, and native rite
dispatch are open. A configured Atoma Host in
[Antimatter](https://github.com/exec-software/exec-antimatter) owns its existing
chat history, model routes, and paired devices. Anomalous will mediate native
actions through its own capability and approval system.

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

## License and support

[MIT License](license) · [Contributors](contributors.md) · [Notice](notice.md)

Support Execute Software on [Ko-fi](https://ko-fi.com/execsoftware).
