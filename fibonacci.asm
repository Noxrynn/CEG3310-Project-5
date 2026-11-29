
.ORIG x3000

        LD R6, STACK_TOP
        AND R5, R5, #0

        LEA R0, PROMPT
        PUTS

        GETC
        ST R0, INPUT_CHAR
        OUT

        LD R0, INPUT_CHAR
        LD R1, ASCII_ZERO
        NOT R1, R1
        ADD R1, R1, #1
        ADD R0, R0, R1
        ST R0, INPUT_N

        HALT

PROMPT      .STRINGZ "Please enter a number n: "
ASCII_ZERO  .FILL x0030
STACK_TOP   .FILL xF000
INPUT_CHAR  .BLKW 1
INPUT_N     .BLKW 1

.END
