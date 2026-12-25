//go:build (mips64 || mips64le) && !llgo && go1.25 && !go1.28

#include "textflag.h"

TEXT ·fastGet(SB), NOSPLIT, $0-8
	MOVV	g, R4
	MOVV	152(R4), R4
	MOVV	R4, ret+0(FP)
	RET
