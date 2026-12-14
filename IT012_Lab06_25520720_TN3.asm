# Ma nguon 3 -- bao cao cuoi ngay (du lieu va main)
.data
aqi:    .word  62,  58,  55,  52,  50,  57,  78, 285, 135, 128, 104,  92
        .word  85,  80,  83,  95, 118, 152, 168, 155, 131, 108,  88,  70
cnt:    .word  0, 0, 0, 0, 0, 0      # so gio cua muc 1..6
n1:     .asciiz "Tot"
n2:     .asciiz "Trung binh"
n3:     .asciiz "Kem"
n4:     .asciiz "Xau"
n5:     .asciiz "Rat xau"
n6:     .asciiz "Nguy hai"
colon:  .asciiz ": "
hrs:    .asciiz " gio\n"
mbad:   .asciiz "Tu muc Kem tro len: "
m1:     .asciiz "Cao nhat: "
m2:     .asciiz " luc "
        .align 2
names:  .word  n1, n2, n3, n4, n5, n6
.text
.globl main
main:
  li   $s0, 111           # hai gia tri dung de kiem tra
  li   $s1, 222
  la   $a0, aqi
  li   $a1, 24
  la   $a2, cnt
  jal  day_report
  addu $s2, $v0, $zero    # so gio tu muc Kem tro len
  la   $a0, cnt
  jal  print_counts
  li   $v0, 4
  la   $a0, mbad
  syscall
  li   $v0, 1
  addu $a0, $s2, $zero
  syscall
  li   $v0, 4
  la   $a0, hrs
  syscall
  la   $a0, aqi
  li   $a1, 24
  jal  max_hour
  addu $s3, $v0, $zero    # AQI cao nhat
  addu $s4, $v1, $zero    # gio cao nhat
  li   $v0, 4
  la   $a0, m1
  syscall
  li   $v0, 1
  addu $a0, $s3, $zero
  syscall
  li   $v0, 4
  la   $a0, m2
  syscall
  li   $v0, 1
  addu $a0, $s4, $zero
  syscall
  li   $v0, 4
  la   $a0, hrs
  syscall
  li   $v0, 10
  syscall

# Ma nguon 4 -- cac thu tuc (dat sau Ma nguon 3)
day_report:
  addi $sp, $sp, -24
  sw   $ra, 20($sp)
  sw   $s4, 16($sp)
  sw   $s3, 12($sp)
  sw   $s2, 8($sp)
  sw   $s1, 4($sp)
  sw   $s0, 0($sp)

  addu $s0, $a0, $zero    # dia chi aqi
  addu $s1, $a1, $zero    # so gio
  addu $s2, $a2, $zero    # dia chi cnt
  li   $s3, 0             # i = 0
  li   $s4, 0             # dem = 0

dr_loop:
  beq  $s3, $s1, dr_done

  sll  $t0, $s3, 2
  addu $t0, $s0, $t0
  lw   $a0, 0($t0)
  jal  aqi_level          # $v0 = muc (1..6)

  addi $t1, $v0, -1
  sll  $t1, $t1, 2
  addu $t1, $s2, $t1
  lw   $t2, 0($t1)
  addi $t2, $t2, 1
  sw   $t2, 0($t1)

  li   $t3, 3
  blt  $v0, $t3, dr_next
  addi $s4, $s4, 1

dr_next:
  addi $s3, $s3, 1
  j    dr_loop

dr_done:
  addu $v0, $s4, $zero
  lw   $s0, 0($sp)
  lw   $s1, 4($sp)
  lw   $s2, 8($sp)
  lw   $s3, 12($sp)
  lw   $s4, 16($sp)
  lw   $ra, 20($sp)
  addi $sp, $sp, 24
  jr   $ra

aqi_level:
  li   $v0, 1
  li   $t0, 50
  ble  $a0, $t0, aqi_done

  li   $v0, 2
  li   $t0, 100
  ble  $a0, $t0, aqi_done

  li   $v0, 3
  li   $t0, 150
  ble  $a0, $t0, aqi_done

  li   $v0, 4
  li   $t0, 200
  ble  $a0, $t0, aqi_done

  li   $v0, 5
  li   $t0, 300
  ble  $a0, $t0, aqi_done

  li   $v0, 6

aqi_done:
  jr   $ra

max_hour:
  addu $t0, $a0, $zero
  addu $t1, $a1, $zero
  addu $t9, $sp, $zero

push_loop:
  addi $sp, $sp, -4
  lh   $t2, 0($t0)
  sw   $t2, 0($sp)
  addi $t0, $t0, 4
  addi $t1, $t1, -1
  bgtz $t1, push_loop

  addi $t3, $t9, -4
  lh   $v0, 0($t3)
  li   $v1, 0
  li   $t4, 1

scan_loop:
  slt  $t7, $t4, $a1
  beq  $t7, $zero, finish_max
  addi $t3, $t3, -4
  lh   $t6, 0($t3)
  slt  $t7, $v0, $t6
  sub  $t7, $zero, $t7
  nor  $t8, $t7, $zero
  and  $t2, $v0, $t8
  and  $t5, $t6, $t7
  or   $v0, $t2, $t5
  and  $t2, $v1, $t8
  and  $t5, $t4, $t7
  or   $v1, $t2, $t5
  addi $t4, $t4, 1
  j    scan_loop

finish_max:
  addu $sp, $t9, $zero
  jr   $ra

print_counts:
  addu $t0, $a0, $zero
  la   $t1, names
  li   $t2, 6
pc_loop:
  beq  $t2, $zero, pc_done
  li   $v0, 4
  lw   $a0, 0($t1)
  syscall
  la   $a0, colon
  syscall
  li   $v0, 1
  lw   $a0, 0($t0)
  syscall
  li   $v0, 4
  la   $a0, hrs
  syscall
  addi $t0, $t0, 4
  addi $t1, $t1, 4
  addi $t2, $t2, -1
  j    pc_loop
pc_done:
  jr   $ra
