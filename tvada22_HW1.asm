.data 

.text

main: 
	li $v0, 5 # waikitxavs integers N
	syscall
	
	move $t0, $v0 # vinaxavr ricxvs N
	li $t4, 0 # t4 shi sul iqneba jami
	li $t2, 10
	
	outer_loop_starts:
	# if N>0
	blez $t0, end_loop
	
	# ni waikitxo
	li $v0, 5
	syscall
	move $t1, $v0  # t1 shi devs axla ni
	
	inner_loop_starts:
	# ni damushaveba
	# t1 shi sul iqneba ricxvi romelic unda gayo
	# t2 shi sul iqneba 10
	# t3 shi sul iqneba ras rcheba, risi ajamvac gvinda
	
	blez $t1, end_inner_loop
	div $t1, $t2
	mfhi $t3 # nashti
	
	mflo $t1 # ricxvi, mag 152 -> 15
	
	add $t4, $t4, $t3
	
	j inner_loop_starts
	
	end_inner_loop:
	#N--;
	addi $t0, $t0, -1
	j outer_loop_starts
	
	end_loop:
	li $v0, 1
	move $a0, $t4
	syscall
	
	li $v0, 10
	syscall