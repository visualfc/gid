//go:build mips && !llgo && go1.28
#include "textflag.h"

TEXT ·fastGet(SB), NOSPLIT, $0-8
	MOVW	g, R3
	MOVW	160(R3), R4
	MOVW	164(R3), R5
	MOVW	R4, ret+0(FP)
	MOVW	R5, ret+4(FP)
	RET
