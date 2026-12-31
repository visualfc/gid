//go:build llgo
// +build llgo

package gid

import _ "unsafe"

//go:linkname rtCurrentGoid runtime.rtCurrentGoid
func rtCurrentGoid() uint64

func Get() uint64 { return rtCurrentGoid() }
