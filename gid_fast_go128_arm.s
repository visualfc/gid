//go:build arm && !llgo && go1.28
#include "textflag.h"

TEXT ·fastGet(SB), NOSPLIT, $0-8
	MOVW	g, R0
	MOVW	160(R0), R1
	MOVW	164(R0), R2
	MOVW	R1, ret+0(FP)
	MOVW	R2, ret+4(FP)
	RET
