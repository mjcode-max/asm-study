// 简单版 - 把所有内容放在代码段
.global _start
.align 2

_start:
    // 系统调用：向标准输出写字符串
    mov x0, #1          // stdout
    adr x1, hello_str   // 字符串地址（这次应该能工作）
    mov x2, #25         // 字符串长度
    mov x16, #4         // write系统调用
    svc #0x80

    // 退出
    mov x0, #0          // 退出码
    mov x16, #1         // exit系统调用
    svc #0x80

hello_str: .asciz "Hello, Mac Assembly World!\n"
