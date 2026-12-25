//go:build 386 && !llgo && go1.28
#include "textflag.h"

#define get_tls(r) MOVL TLS, r

TEXT ·fastGet(SB), NOSPLIT, $0-8
	get_tls(CX)
	MOVL	0(CX)(TLS*1), AX
	MOVL	160(AX), BX
	MOVL	164(AX), CX
	MOVL	BX, ret+0(FP)
	MOVL	CX, ret+4(FP)
	RET
