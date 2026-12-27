//go:build llgo
// +build llgo

package gid

import (
	"unsafe"
)

//go:linkname rtCurrentG runtime.rtCurrentG
func rtCurrentG() *g

type g struct {
	gcFrame     unsafe.Pointer
	rootFrame   unsafe.Pointer
	activeFrame unsafe.Pointer
	m           unsafe.Pointer
	goid        uint64
	fn          unsafe.Pointer
	schedNext   *g
	// profLabels   unsafe.Pointer
	// isMainCoro   uint32 // 1 while rtSched.mainG runs as stackless coroutine (atomic)
	// parkState    uint32
	// lockedParked uint32
	// mParkFutex   uint32
	// flags        uint32
	// allGIdx      uint32 // 1-based slot index in rtAllG (0 = untracked)
	// lockedCount  uint16
	// status       uint8
	// waitReason   uint8
	// isMain       bool
	// isFuncVal    bool
	// isCoro       bool
	// panicOnFault bool
	// inlineWait   sudog
	// inlineLeaf   gInlineLeaf
	// timer        *rtTimer
}

func Get() uint64 {
	return rtCurrentG().goid
}
