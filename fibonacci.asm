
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

        LD R0, INPUT_N
        ADD R6, R6, #-1
        STR R0, R6, #0

        JSR FIB

        ADD R6, R6, #1
        ST R0, FIB_RESULT

        LEA R0, RESULT_START
        PUTS

        LD R0, INPUT_N
        LD R1, ASCII_ZERO
        ADD R0, R0, R1
        OUT

        LEA R0, RESULT_MIDDLE
        PUTS

        LD R0, FIB_RESULT
        AND R1, R1, #0

TENS_LOOP
        ADD R2, R0, #-10
        BRn TENS_DONE

        ADD R0, R2, #0
        ADD R1, R1, #1
        BR TENS_LOOP

TENS_DONE
        ADD R3, R0, #0

        ADD R1, R1, #0
        BRz PRINT_ONES

        LD R2, ASCII_ZERO
        ADD R0, R1, R2
        OUT

PRINT_ONES
        LD R2, ASCII_ZERO
        ADD R0, R3, R2
        OUT

        LD R0, NEWLINE
        OUT

        HALT

FIB
        ADD R6, R6, #-1
        STR R7, R6, #0

        ADD R6, R6, #-1
        STR R5, R6, #0

        ADD R5, R6, #0

        LDR R0, R5, #2

        BRz FIB_BASE

        ADD R1, R0, #-1
        BRz FIB_BASE

        ADD R0, R0, #-1
        ADD R6, R6, #-1
        STR R0, R6, #0

        JSR FIB

        ADD R6, R6, #1

        ADD R6, R6, #-1
        STR R0, R6, #0

        LDR R0, R5, #2
        ADD R0, R0, #-2

        ADD R6, R6, #-1
        STR R0, R6, #0

        JSR FIB

        ADD R6, R6, #1

        LDR R1, R6, #0
        ADD R6, R6, #1

        ADD R0, R0, R1
        BR FIB_RETURN

FIB_BASE
        LDR R0, R5, #2

FIB_RETURN
        LDR R5, R6, #0
        ADD R6, R6, #1

        LDR R7, R6, #0
        ADD R6, R6, #1

        RET

PROMPT      .STRINGZ "Please enter a number n: "
ASCII_ZERO  .FILL x0030
STACK_TOP   .FILL xF000
INPUT_CHAR  .BLKW 1
INPUT_N     .BLKW 1
FIB_RESULT  .BLKW 1
RESULT_START    .STRINGZ "F("
RESULT_MIDDLE   .STRINGZ ") = "
NEWLINE         .FILL x000A


.END
