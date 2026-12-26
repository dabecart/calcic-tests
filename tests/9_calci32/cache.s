    # Test automatic cache loading and flushing.

    .section text
    .global main
main:
    mov $0xbebecafe, %r0
    sto %r0, 0x00000000

    mov $0xdeadbeef, %r0
    sto %r0, 0x00020000

    mov $0x8badf00d, %r0
    sto %r0, 0x00040000

    mov $0xb16b00b5, %r0
    sto %r0, 0x00060000


    mov 0x00000000, %r0
    mov $0xbebecafe, %r1
    sub %r0, %r1
    bne failure

    mov 0x00020000, %r0
    mov $0xdeadbeef, %r1
    sub %r0, %r1
    bne failure

    mov 0x00040000, %r0
    mov $0x8badf00d, %r1
    sub %r0, %r1
    bne failure

    mov 0x00060000, %r0
    mov $0xb16b00b5, %r1
    sub %r0, %r1
    bne failure

    clr %r0
    ret

failure:
    set %r0
    ret