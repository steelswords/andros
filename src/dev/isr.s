.section .bss
.global isrReturnValue
isrReturnValue:
  .long 0

.section .text

.global defaultInterruptServiceRoutine
defaultInterruptServiceRoutine:
  mov $3, %rax
  mov %rax, isrReturnValue
  ret


.global  isr_wrapper
isr_wrapper:
  push %rax
  cld
  call defaultInterruptServiceRoutine
  pop %rax
  iret

