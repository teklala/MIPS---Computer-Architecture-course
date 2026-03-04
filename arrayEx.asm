.data 
	myArray: .space 12
	
.text
	la $t0, myArray
	
	li $t1, 1
	li $t2, 2
	li $t3, 3
	
	sw $t1, 0($t0)
	sw $t2, 4($t0)
	sw $t3, 8($t0)
	
	li $v0, 1
	lw $a0, 8($t0)
	syscall
	
	li $v0, 10
	syscall