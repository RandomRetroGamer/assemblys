; -----------------------------------------------------------------------------
; Hello World for Windows x64 MASM
; -----------------------------------------------------------------------------

; Declare external Windows API functions
EXTERN GetStdHandle : PROC
EXTERN WriteConsoleA : PROC
EXTERN ExitProcess : PROC

.DATA
    ; Define standard output handle constant
    STD_OUTPUT_HANDLE EQU -11

    ; The message string to display
    msg BYTE "Hello, World!", 13, 10
    msgLen QWORD $ - msg                     ; Dynamically calculate string length

    ; Reserve uninitialized memory for bytes written (required by WriteConsoleA)
    bytesWritten DWORD ?

.CODE
main PROC
    ; --- 1. Setup Stack Frame & Shadow Space ---
    ; Allocate 40 bytes of shadow space: 32 bytes for parameters + 8 for alignment
    sub rsp, 40

    ; --- 2. Get Standard Output Handle ---
    ; RCX = STD_OUTPUT_HANDLE
    mov rcx, STD_OUTPUT_HANDLE
    call GetStdHandle
    
    ; The handle return value is stored in RAX. Save it into RCX for the next call.
    mov rcx, rax

    ; --- 3. Write to the Console ---
    ; WriteConsoleA(handle, &msg, length, &bytesWritten, reserved)
    ; RCX = Console Handle (already set via 'mov rcx, rax')
    lea rdx, msg                             ; RDX = Pointer to our message string
    mov r8, msgLen                           ; R8 = Length of the message
    lea r9, bytesWritten                     ; R9 = Pointer to bytes written variable
    mov qword ptr [rsp + 32], 0              ; 5th argument passed on the stack (Must be NULL)
    call WriteConsoleA

    ; --- 4. Terminate the Process ---
    ; ExitProcess(exitCode)
    mov rcx, 0                               ; RCX = Exit Code (0 = success)
    call ExitProcess

main ENDP
END
