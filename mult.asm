.data
num1 : .word 23
num2 : .word 2
addmsg : .asciiz "Addition result is: \n"
submsg : .asciiz "substraction result is: \n"
mulmsg : .asciiz "Multiplication result is: \n"

.text

lw $t0 , num1
lw $t1 , num2

#mult 

mult $t0 , $t1
mflo $t2

li $v0 , 4
la $a0 , mulmsg
syscall

li $v0 , 1
move $a0 , $t2
syscall