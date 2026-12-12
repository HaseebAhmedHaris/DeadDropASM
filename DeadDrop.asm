INCLUDE Irvine32.inc

.data
    ; Strings
    msg_login   BYTE "--- SECRET AGENT LOGIN ---", 0Dh, 0Ah, "Enter Password: ", 0
    msg_success BYTE 0Dh, 0Ah, "ACCESS GRANTED! Welcome Agent.", 0Dh, 0Ah, 0
    msg_fail    BYTE 0Dh, 0Ah, "ACCESS DENIED! Intruder Alert.", 0Dh, 0Ah, 0
    
    msg_menu    BYTE 0Dh, 0Ah, "--- SECRET VAULT MENU ---", 0Dh, 0Ah
                BYTE "1. Save Note", 0Dh, 0Ah
                BYTE "2. View Note", 0Dh, 0Ah
                BYTE "3. Logout", 0Dh, 0Ah
                BYTE "Enter Choice: ", 0
                
    msg_saved   BYTE 0Dh, 0Ah, "Note Saved Successfully!", 0Dh, 0Ah, 0
    msg_view    BYTE 0Dh, 0Ah, "Your Secret Note: ", 0
    msg_empty   BYTE 0Dh, 0Ah, "Vault is empty!", 0Dh, 0Ah, 0
    msg_logout  BYTE 0Dh, 0Ah, "Logging out... Goodbye Agent.", 0Dh, 0Ah, 0

    ; Password & Encryption (Krazy Twist)
    xor_key     BYTE 0AAh
    plain_pass  BYTE "secret"
    pass_len    EQU $ - plain_pass  ; 6 characters
    
    enc_pass    BYTE 6 DUP(0)       ; Encrypted password store karne ke liye
    user_input  BYTE 20 DUP(0)      ; User input buffer
    
    ; Note (Pre-loaded with a Secret Message)
    note_buffer BYTE "TOP SECRET: Sir Shabeeb Will Award Us Full Marks", 0Dh, 0Ah
                BYTE "Assumption: Inshallah", 0
                BYTE 60 DUP(0) ; Buffer ki baqi jagah khali hai

.code
main PROC
    ; ==========================================
    ; STEP 1: ENCRYPT THE ACTUAL PASSWORD
    ; ==========================================
    mov ecx, pass_len
    mov esi, 0
encrypt_loop:
    mov al, plain_pass[esi]
    xor al, xor_key
    mov enc_pass[esi], al
    inc esi
    loop encrypt_loop

    ; ==========================================
    ; STEP 2: LOGIN PROMPT & MASKED INPUT
    ; ==========================================
    mov edx, OFFSET msg_login
    call WriteString

    mov esi, 0 ; Index counter
input_loop:
    call ReadChar       ; Character read karega
    
    ; --- Check karo ke waqai koi key dabi hai ya nahi ---
    test al, al         ; Agar AL == 0, matlab koi key nahi dabi
    jz input_loop       ; Wapas wait karo
    
    cmp al, 0Dh         ; Check Enter key
    je verify_pass
    
    ; --- Buffer Overflow se bachao (Max 19 characters) ---
    cmp esi, 19
    jae input_loop      ; Agar limit puri ho gayi, toh mazeed input ignore karo
    
    ; --- BACKSPACE TRICK (Character ko mita kar * lagana) ---
    push eax            ; Original character ko save karo
    
    mov al, 8           ; ASCII 8 = Backspace
    call WriteChar      ; Cursor ek step peeche karo
    mov al, ' '
    call WriteChar      ; Space print karke character mita do
    mov al, 8
    call WriteChar      ; Cursor ko wapas peeche lao
    
    pop eax             ; Original character wapas lo
    
    ; Krazy Twist: XOR user input and save
    xor al, xor_key
    mov user_input[esi], al
    inc esi
    
    ; Print asterisk
    mov al, '*'
    call WriteChar
    jmp input_loop

    ; ==========================================
    ; STEP 3: PASSWORD COMPARISON
    ; ==========================================
verify_pass:
    ; Check length
    cmp esi, pass_len
    jne login_fail

    ; Compare encrypted arrays
    mov ecx, pass_len
    mov esi, 0
compare_loop:
    mov al, user_input[esi]
    cmp al, enc_pass[esi]
    jne login_fail
    inc esi
    loop compare_loop
    jmp login_success

login_fail:
    mov edx, OFFSET msg_fail
    call WriteString
    jmp exit_prog

login_success:
    mov edx, OFFSET msg_success
    call WriteString

    ; ==========================================
    ; STEP 4: MAIN MENU (JMP Navigation)
    ; ==========================================
display_menu:
    mov edx, OFFSET msg_menu
    call WriteString
    
    call ReadChar       ; Menu ke liye normal read
    test al, al
    jz display_menu
    cmp al, '1'
    je save_note
    cmp al, '2'
    je view_note
    cmp al, '3'
    je logout
    jmp display_menu

    ; ==========================================
    ; STEP 5: SAVE NOTE 
    ; ==========================================
save_note:
    call Crlf
    
    ; 1. Purane note ka end dhoondo (jahan 0 likha ho)
    mov esi, 0
find_end:
    cmp BYTE PTR note_buffer[esi], 0
    je found_end
    inc esi
    jmp find_end
    
found_end:
    ; Ab ESI purane note ke aakhir par hai. 
    ; Yahan ek space ya newline daal sakte hain taake naya note alag lage.
    mov note_buffer[esi], 0Dh
    inc esi
    mov note_buffer[esi], 0Ah
    inc esi
    
    ; 2. Naya note input karo (ESI ab aage se shuru hoga)
save_loop:
    call ReadChar
    test al, al
    jz save_loop
    cmp al, 0Dh
    je save_done
    
    ; Buffer limit check (Total 130 bytes buffer hai, 120 par stop kardo)
    cmp esi, 120
    jae save_loop       
    
    mov note_buffer[esi], al
    inc esi
    jmp save_loop

save_done:
    mov BYTE PTR note_buffer[esi], 0 ; Null terminator
    mov edx, OFFSET msg_saved
    call WriteString
    jmp display_menu

    ; ==========================================
    ; STEP 6: VIEW NOTE
    ; ==========================================
view_note:
    cmp BYTE PTR note_buffer[0], 0
    je empty_vault
    
    mov edx, OFFSET msg_view
    call WriteString
    mov edx, OFFSET note_buffer
    call WriteString
    jmp display_menu

empty_vault:
    mov edx, OFFSET msg_empty
    call WriteString
    jmp display_menu

    ; ==========================================
    ; STEP 7: LOGOUT
    ; ==========================================
logout:
    mov edx, OFFSET msg_logout
    call WriteString
    jmp exit_prog

exit_prog:
    exit
main ENDP
END main