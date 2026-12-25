//go:build ppc64 && !llgo && go1.28
#include "textflag.h"

TEXT ·fastGet(SB), NOSPLIT, $0-8
	ldd	g, r1
	ldd	160(r1), r1
	std	r1, ret+0(FP)
	RET
