@ CG2028 Assignment, Sem 2, AY 2021/22
@ (c) CG2028 Teaching Team, ECE NUS, 2021
@ Li Xi Yuan and Kumaravel Vignesh

    .syntax unified
    .cpu cortex-m3
    .thumb
    .text
    .align 2
    .global classification
    .thumb_func

@ R0: pointer to eight (x, y) points; returns the majority class.
@ R1: pointer to two (x, y) centroids.
@ R2: points remaining; R3/R4: counts for classes 0/1.
@ R5/R6: centroid 0 coordinates, reused for the two squared distances.
@ R7/R8: centroid 1 coordinates; R9/R10: current point coordinates.
@ R11/R12: coordinate differences and their squares.
classification:
    push {r4-r11}
    mov r2, #8
    mov r3, #0
    mov r4, #0
    ldr r5, [r1]
    ldr r6, [r1, #4]
    ldr r7, [r1, #8]
    ldr r8, [r1, #12]

.Lpoint:
    @ Load the next coordinate pair and calculate distance to centroid 0.
    ldr r9, [r0], #4
    ldr r10, [r0], #4
    sub r11, r5, r9
    sub r12, r6, r10
    mul r11, r11
    mul r12, r12
    add r5, r11, r12

    @ Calculate distance to centroid 1.
    sub r11, r7, r9
    sub r12, r8, r10
    mul r11, r11
    mul r12, r12
    add r6, r11, r12

    @ Equal distances go to class 1.
    cmp r5, r6
    ite lt
    addlt r3, #1
    addge r4, #1

    @ Reload centroid 0 after using its registers for the distances.
    ldr r5, [r1]
    ldr r6, [r1, #4]
    subs r2, #1
    bne .Lpoint

    @ Equal class counts return class 0.
    cmp r3, r4
    ite ge
    movge r0, #0
    movlt r0, #1
    pop {r4-r11}
    bx lr
