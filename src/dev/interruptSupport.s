.section .data

.global interruptReturnValue
interruptReturnValue:
  .long 12

.section .text
.global defaultISR
defaultISR:
  push %rax
  mov $222, %rax
  mov %rax, interruptReturnValue
  pop %rax
  iret
  
  
  
.global testInterrupts
testInterrupts:
  int $0x50
  ret

.set RFLAGS_IF_BIT, 0x200
.global enableInterruptFlag
enableInterruptFlag:
  sti
  # Um.... Why am I returning here?
  ret
  pushf
  xor %rax, %rax
  pop %rax
  or %rax, RFLAGS_IF_BIT
  push %rax
  popf
  ret
