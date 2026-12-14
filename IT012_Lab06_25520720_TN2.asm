# Ma nguon 2 -- gio co chi so AQI cao nhat
.data
aqi:  .word  62,  58,  55,  52,  50,  57,  78, 112, 135, 128, 104,  92
      .word  85,  80,  83,  95, 118, 152, 168, 155, 131, 108,  88,  70
m1:   .asciiz "Cao nhat: "
m2:   .asciiz " luc "
m3:   .asciiz " gio\n"
.text
.globl main
main:
  la   $a0, aqi           # lan goi 1: ca ngay
  li   $a1, 24
  jal  max_hour
  add  $a0, $v0, $zero
  add  $a1, $v1, $zero
  jal  print_max

  # >>> lan goi 2: 8 gio dau ngay (gio 0 den gio 7)
  la   $a0, aqi
  li   $a1, 8
  jal  max_hour
  add  $a0, $v0, $zero
  add  $a1, $v1, $zero
  jal  print_max

  # >>> lan goi 3: 12 gio cuoi ngay, bat dau tu aqi[12]
  la   $a0, aqi
  addi $a0, $a0, 48
  li   $a1, 12
  jal  max_hour
  add  $a0, $v0, $zero
  add  $a1, $v1, $zero
    addi $a1, $v1, 12 # (them vao)
  jal  print_max

  li   $v0, 10
  syscall

# max_hour: $a0 = dia chi mang, $a1 = so phan tu (>= 1)
#   tra ve $v0 = gia tri lon nhat, $v1 = chi so cua no
#   (neu co nhieu gia tri bang nhau, lay chi so nho nhat)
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

# print_max (cho san): $a0 = chi so AQI, $a1 = gio
print_max:
  add  $t0, $a0, $zero
  li   $v0, 4
  la   $a0, m1
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, m2
  syscall
  li   $v0, 1
  add  $a0, $a1, $zero
  syscall
  li   $v0, 4
  la   $a0, m3
  syscall
  jr   $ra
