; Name: Ghena Mohammad Hany
; Student ID:2025001231
; Section: 2
;Question:Q3-Even and Odd Counting

LXI H, 2500H 
MOV C, M 
INX H 
MVI D, 00H 
MVI E, 00H 

LOOP: MOV A, M 
      ANI 01H 
      JZ EVEN 
      INR E 
      JMP NEXT
EVEN: INR D 
NEXT: INX H 
      DCR C
      JNZ LOOP 

MOV A, D
STA 2600H 
MOV A, E
STA 2601H 
HLT