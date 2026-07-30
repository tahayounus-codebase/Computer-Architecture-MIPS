.data
    msg1: .asciiz "Enter First Number: "
    msg2: .asciiz "Enter Second Number: "
    msg3: .asciiz "Enter Third Number: "
    msg4: .asciiz "Enter Fourth Number: "
    msg5: .asciiz "\nMultiplication of First and Second: "
    msg6: .asciiz "\nDivision of First and Second: "
    msg7: .asciiz "\nMultiplication of Third and Fourth: "
    msg8: .asciiz "\nDivision of Third and Fourth: "
.text
    li $v0,4
    la $a0,msg1
    syscall
    li $v0,5
    syscall
    move $t0,$v0
    li $v0,4
    la $a0,msg2
    syscall
    li $v0,5
    syscall
    move $t1,$v0
    li $v0,4
    la $a0,msg3
    syscall
    li $v0,5
    syscall
    move $t2,$v0
    li $v0,4
    la $a0,msg4
    syscall
    li $v0,5
    syscall
    move $t3,$v0
    mult $t0,$t1
    mflo $t4
    div $t0,$t1
    mflo $t5
    mult $t2,$t3
    mflo $t6
    div $t2,$t3
    mflo $t7
    li $v0,4
    la $a0,msg5
    syscall
    li $v0,1
    move $a0,$t4
    syscall
    li $v0,4
    la $a0,msg6
    syscall
    li $v0,1
    move $a0,$t5
    syscall
    li $v0,4
    la $a0,msg7
    syscall
    li $v0,1
    move $a0,$t6
    syscall
    li $v0,4
    la $a0,msg8
    syscall
    li $v0,1
    move $a0,$t7
    syscall
    li $v0,10
    syscall