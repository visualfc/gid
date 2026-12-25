//go:build ignore

package main

import (
	"fmt"
	"unsafe"
)

type stack struct {
	lo uintptr
	hi uintptr
}

type gobuf struct {
	sp   uintptr
	pc   uintptr
	g    uintptr // guintptr is a pointer to g, but in assembly we treat it as uintptr for offset calculation
	ctxt unsafe.Pointer
	lr   uintptr
	bp   uintptr
}

type traceSchedResourceState struct {
	statusTraced [3]uint8
	seq          [2]uint32
}

type gTraceState struct {
	traceSchedResourceState
}

type wasmContPerG struct{}

type g struct {
	stack        stack
	stackguard0  uintptr
	stackguard1  uintptr
	_panic       uintptr
	_defer       uintptr
	m            uintptr
	sched        gobuf
	syscallsp    uintptr
	syscallpc    uintptr
	syscallbp    uintptr
	stktopsp     uintptr
	param        unsafe.Pointer
	atomicstatus uint32
	trace        gTraceState
	wasmCont     wasmContPerG
	goid         uint64
}

func main() {
	fmt.Printf("Offset of goid: %d\n", unsafe.Offsetof(g{}.goid))
}
