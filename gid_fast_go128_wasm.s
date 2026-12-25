//go:build wasm && !llgo && go1.28
#include "textflag.h"

TEXT ·fastGet(SB), NOSPLIT, $0-8
	getg(T0)
	MOVQ	T0, AX
	MOVD	160(AX), AX
	MOVQ	AX, ret+0(FP)
	RET
