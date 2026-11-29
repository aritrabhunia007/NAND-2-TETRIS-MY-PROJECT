// Box.asm -- filled box, height = 70 rows, width = 4 words (64 px)
// start word column 10, pixel row 100 -> 16384 + 100*32 + 10 = 19594
@19594      // START
D=A
@addr
M=D
@70         // H (rows)
D=A
@rows
M=D
(LOOP)
@rows
D=M
@END
D;JEQ
@4          // W (words per row)
D=A
@cols
M=D
@addr
D=M
@p
M=D
(ROW)
@cols
D=M
@NEXTROW
D;JEQ
@p
A=M
M=-1
@p
M=M+1
@cols
M=M-1
@ROW
0;JMP
(NEXTROW)
@32
D=A
@addr
M=D+M
@rows
M=M-1
@LOOP
0;JMP
(END)
@END
0;JMP
