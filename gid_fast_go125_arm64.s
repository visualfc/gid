//go:build arm64 && !llgo && go1.25 && !go1.28

#include "textflag.h"

TEXT ·fastGet(SB), NOSPLIT, $0-8
	MOVD	g, R8
	MOVD	152(R8), R8
	MOVD	R8, ret+0(FP)
	RET
