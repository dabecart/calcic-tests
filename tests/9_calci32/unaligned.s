    # Test reading of unaligned memory.

    .section data
data:
    .long 0

    .section text
    .global main
main:
    mov $0xcafe0000, %r0
    sto %r0, data
    mov $0x0000bebe, %r0
    sto %r0, data+4

    mov data, %r0
    mov $0xcafe0000, %r1
    sub %r0, %r1
    bne error

    mov data+1, %r0
    mov $0xbecafe00, %r1
    sub %r0, %r1
    bne error

    mov data+2, %r0
    mov $0xbebecafe, %r1
    sub %r0, %r1
    bne error

    mov data+3, %r0
    mov $0x00bebeca, %r1
    sub %r0, %r1
    bne error

    mov data+4, %r0
    mov $0x0000bebe, %r1
    sub %r0, %r1
    bne error

    # Test writing to unaligned memory.
    mov $0xb1, %r0
    sto8 %r0, data+3
    mov $0x6b, %r0
    sto8 %r0, data+2
    mov $0xb, %r0
    sto8 %r0, data+1
    mov $0x13, %r0
    sto8 %r0, data

    mov data, %r0
    mov $0xb16b0b13, %r1
    sub %r0, %r1
    bne error

    clr %r0
    ret

error:
    set %r0
    ret
