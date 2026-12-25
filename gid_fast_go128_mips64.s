//go:build mips64 && !llgo && go1.28
#include "textflag.h"

TEXT ·fastGet(SB), NOSPLIT, $0-8
	MOVD	g, R18
	MOVD	160(R18), R18
	MOVD	R18, ret+0(FP)
	RET
