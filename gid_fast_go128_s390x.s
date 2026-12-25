//go:build s390x && !llgo && go1.28
#include "textflag.h"

TEXT ·fastGet(SB), NOSPLIT, $0-8
	LD    g, R2
	LD    160(R2), R2
	ST    R2, ret+0(FP)
	BR    $0
