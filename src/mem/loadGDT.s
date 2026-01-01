.section bss
gdtr: 
  .word 0 # size
  .long 0 # address

.section .text
.global _loadGDT

_loadGDT:
  cli
  mov 8(%rsp), %rax
  lgdt (%rax)
  #jmp $0x08, $loadSegmentRegisters
  #jmp $loadSegmentRegisters

loadSegmentRegisters:
  mov $0x10, %rax
  mov %ax, %ds
  mov %ax, %es
  mov %ax, %fs
  mov %ax, %gs
  mov %ax, %ss
  sti
  ret
