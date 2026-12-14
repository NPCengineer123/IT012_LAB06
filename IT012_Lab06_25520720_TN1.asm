.data
prompt: .asciiz "Nhap chi so AQI (0-500): "
err:    .asciiz "Chi so khong hop le\n"
msg:    .asciiz "Muc "
dash:   .asciiz " - "
nl:     .asciiz "\n"
n1:     .asciiz "Tot"
n2:     .asciiz "Trung binh"
n3:     .asciiz "Kem"
n4:     .asciiz "Xau"
n5:     .asciiz "Rat xau"
n6:     .asciiz "Nguy hai"
        .align 2
names:  .word n1, n2, n3, n4, n5, n6

.text
.globl main
main:
input:
  li   $v0, 4
  la   $a0, prompt
  syscall

  li   $v0, 5
  syscall
  addu $s0, $v0, $zero

  bltz $s0, wrong_aqi
  li   $t0, 500
  bgt  $s0, $t0, wrong_aqi
  j    valid_aqi

wrong_aqi:
  li   $v0, 4
  la   $a0, err
  syscall
  j    input

valid_aqi:
  addu $a0, $s0, $zero
  jal  aqi_level
  addu $s1, $v0, $zero

  li   $v0, 4
  la   $a0, nl
  syscall

  li   $v0, 10
  syscall

aqi_level:
  addi $sp, $sp, -8
  sw   $ra, 4($sp)
  sw   $s0, 0($sp)

  addu $s0, $a0, $zero
  li   $v0, 1

  li   $t0, 50
  ble  $s0, $t0, aqi_print

  li   $v0, 2
  li   $t0, 100
  ble  $s0, $t0, aqi_print

  li   $v0, 3
  li   $t0, 150
  ble  $s0, $t0, aqi_print

  li   $v0, 4
  li   $t0, 200
  ble  $s0, $t0, aqi_print

  li   $v0, 5
  li   $t0, 300
  ble  $s0, $t0, aqi_print

  li   $v0, 6

aqi_print:
  addu $t2, $v0, $zero

  li   $v0, 4
  la   $a0, msg
  syscall

  li   $v0, 1
  addu $a0, $t2, $zero
  syscall

  li   $v0, 4
  la   $a0, dash
  syscall

  la   $t0, names
  addi $t1, $t2, -1
  sll  $t1, $t1, 2
  add  $t0, $t0, $t1
  lw   $a0, 0($t0)
  li   $v0, 4
  syscall

  addu $v0, $t2, $zero

  lw   $s0, 0($sp)
  lw   $ra, 4($sp)
  addi $sp, $sp, 8
  jr   $ra
