.syntax unified
.cpu cortex-m4
.fpu softvfp
.thumb

.equ RCC_BASE,      (0x40023800)
.equ RCC_AHB1ENR,   (RCC_BASE + 0x30)
.equ RCC_AHB1ENR_GPIODEN,   (1 << 3)

.equ GPIOD_BASE,    (0x40020c00)
.equ GPIOD_MODER,   (GPIOD_BASE + 0x00)
.equ GPIOD_MODER_14_MASK,       (0b11 << 28)
.equ GPIOD_MODER_14_OUTPUT,     (0b01 << 28)
.equ GPIOD_BSRR,        (GPIOD_BASE + 0x18)

.global main
main:
    @ Enable clock to GPIOD
    ldr     r0, =RCC_AHB1ENR
    ldr     r1, [r0]
    orr     r1, RCC_AHB1ENR_GPIODEN
    str     r1, [r0]

    @ Set GPIOD14 as output
    ldr     r0, =GPIOD_MODER
    ldr     r1, [r0]
    and     r1, ~GPIOD_MODER_14_MASK
    orr     r1, GPIOD_MODER_14_OUTPUT
    str     r1, [r0]


loop:
    ldr     r0, =GPIOD_BSRR
    mov     r1, 1 << 14
    str     r1, [r0]

    ldr     r0, =2000000
    bl      delay

    ldr     r0, =GPIOD_BSRR
    mov     r1, 1 << (14 + 16)
    str     r1, [r0]

    ldr     r0, =2000000
    bl      delay

    b   loop

delay:
delay_loop:
    subs    r0, #1
    bne     delay_loop 
    bx      lr