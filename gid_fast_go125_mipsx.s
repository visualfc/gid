//go:build (mips || mipsle) && !llgo && go1.25 && !go1.28

#include "textflag.h"

TEXT ·fastGet(SB), NOSPLIT, $0-8
	MOVW	g, R4
	MOVW	80(R4), R5
	MOVW	84(R4), R6
	MOVW	R5, ret+0(FP)
	MOVW	R6, ret+4(FP)
	RET
