 	.syntax unified
 	.cpu cortex-m3
 	.thumb
 	.align 2
 	.global	classification
 	.thumb_func

@ CG2028 Assignment, Sem 2, AY 2021/21
@ (c) CG2028 Teaching Team, ECE NUS, 2021

@ student 1: Name: Li Xi Yuan, Matriculation No.: A0217890X
@ student 2: Name: Kumaravel Vignesh, Matriculation No.: A0218549U

@Register map
@R0 - points10 pointer, returns class
@R1 - centroid10 pointer
@R2 - loop counter
@R3 - d0_counter
@R4 - d1_counter
@R5 - c0 x, distance from c0
@R6 - c0 y, distance from c1
@R7 - c1 x
@R8 - c1 y
@R9 - current point x
@R10 - current point y
@R11 - (cx - point x)^2
@R12 - (cy - point y)^2

classification:
@ PUSH / save (only those) registers which are modified by your function
		PUSH {R2-R12,R14}
@ parameter registers need not be saved.
@ write asm function body here
		MOV R2, #8 	@
		MOV R3, #0
		MOV R4, #0
		LDR R5, [R1] 	@
		LDR R6, [R1,#4] 	@
		LDR R7, [R1,#8]
		LDR R8, [R1,#12]

	loop:
		@distance to c0
		LDR R9, [R0], #4 	@
		LDR R10, [R0], #4
		SUB R11, R5, R9 	@
		SUB R12, R6, R10
		MUL R11, R11 	@
		MUL R12, R12
		ADD R5, R11, R12 	@

		@distance to c1
		SUB R11, R7, R9
		SUB R12, R8, R10
		MUL R11, R11
		MUL R12, R12
		ADD R6, R11, R12

		@comparing
		CMP R5, R6 	@
		ITE LT
		ADDLT R3, #1
		ADDGE R4, #1

		@restore c0 to R5,R6, next loop
		LDR R5, [R1]
		LDR R6, [R1,#4]
		SUBS R2, #1 	@
		BNE loop 	@

	end:
		CMP R3, R4
		ITE GE
		MOVGE R0, #0
		MOVLT R0, #1

@ POP / restore original register values. DO NOT save or restore R0. Why?
		POP {R2-R12,R14}
@ return to C program
		BX	LR


@label: .word value

@.lcomm label num_bytes
