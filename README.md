# gid
golang routine id

- Go uses assembly fast paths on supported architectures.
- LLGo uses the runtime-provided `runtime.rtCurrentGoid` helper.

Supported Go versions: Go 1.23 through 1.28.
Supported architectures: 386, amd64, arm, arm64, loong64, mips, mipsle,
mips64, mips64le, ppc64, ppc64le, riscv64, s390x, and wasm.

Go 1.23 and Go 1.24 use the `go123` assembly fast paths. Go 1.25 through
Go 1.27 use the `go125` assembly fast paths. Go 1.28 uses the
`gid_fast_go128_*.s` assembly fast paths. Go 1.28 Wasm uses
`gid_fast_go128_stackswitch_wasm.s` when `GOWASM=stackswitch`. Earlier Go
versions use the portable `GetSlow` fallback.

```
import "github.com/visualfc/gid"

var id uint64 = gid.Get()

// Portable fallback when runtime layout compatibility is more important
// than performance.
var slowID uint64 = gid.GetSlow()
```
