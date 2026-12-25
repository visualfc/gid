//go:build riscv64 && !llgo && go1.28
#include "textflag.h"

TEXT ·fastGet(SB), NOSPLIT, $0-8
	MV S0, T0
	LD T0, 160(T0)
	SD T0, ret+0(FP)
	RET
