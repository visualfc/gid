//go:build loong64 && !llgo && go1.28
#include "textflag.h"

TEXT ·fastGet(SB), NOSPLIT, $0-8
	MOVD	g, R10
	MOVD	160(R10), R10
	MOVD	R10, ret+0(FP)
	RET
