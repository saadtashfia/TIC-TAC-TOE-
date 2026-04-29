.MODEL SMALL
.STACK 100H
.DATA
    GAME_FINISHED DB "GAME OVER$" 
    WELCOME_TEXT DB "Welcome to TIC-TAC-TOE!!!$" 
    ;LINE1 DB '                                   ', '_', '|', '_', '|', '_', '$' ;DOLLAR SIGN INDICATES STRING IS PRESENT IN THE ARRAY 
    LINE2 DB '                                   ', '_', '_', '_', '_', '_', '$'   
    WANT_TO_SEE_INDEX DB "Do you want to see the index of each of the places in the grid?$"      
    PRESS_ANY_KEY DB "Press any key to see the index. --> $" 
    SPACE DB "                                   $" 
    VERTICAL DB '|'
    I1 DB '_'
    I2 DB '_'
    I3 DB '_'
    I4 DB '_'
    I5 DB '_'
    I6 DB '_'
    I7 DB '_'
    I8 DB '_'
    I9 DB '_'   
    ENTER_INDEX DB "Enter index no.: $"
    PLAYER DB "Player No.: $"
    PLAYER_NO DB 32H ;2  
    SYMBOL DB ? 
    INDEX DB ?   
    WRONG_INDEX_TEXT DB "The index input is wrong, please re-enter. --> $"  
    WRONG_SYMBOL_TEXT DB "The symbol input is wrong, please re-enter. --> $"  
    CHOOSE_SYMBOL DB "Choose the symbol Player 1 wants to play with (X/O): $"
    INPUT_PRESENT DB "Input has already been placed in this index earlier. Please re-enter index. -->$"
    one db ? 
    W1 DB 'Player $'
    W2 DB ' won the game!$'
    TIE DB 'The game is a tie!$'
.CODE
    MAIN PROC
        MOV AX, @DATA
        MOV DS, AX  
        
        LEA DX, WELCOME_TEXT ;Welcome to TIC-TAC-TOE!!!
        MOV AH, 9
        INT 21H
        
        CALL NEW_LINE
        
        ;DRAW THE TIC-TAC-TOE GRID
        CALL DRAW_GRID           
        ;-----------------------        
         
        LEA DX, WANT_TO_SEE_INDEX ;Do you want to see the index of each of the places in the grid?
        MOV AH, 9
        INT 21H   
        
        CALL NEW_LINE  
         
        LEA DX, PRESS_ANY_KEY ;Press any key to see the index. --> 
        MOV AH, 9
        INT 21H 
        
        ;PRESSING ANY KEY AS INPUT
        
        MOV AH, 1
        INT 21H
        
        CALL NEW_LINE
        
        ;-----------------------     
        
        ;DRAW THE TIC-TAC-TOE GRID WITH INDEXING
        
        ;-----------------------  
         
        MOV I1, '1'
        MOV I2, '2' 
        MOV I3, '3'
        MOV I4, '4'
        MOV I5, '5'
        MOV I6, '6'
        MOV I7, '7'
        MOV I8, '8'
        MOV I9, '9'
        CALL DRAW_GRID 
        
        ;-----------------------     
        
        ;TAKE INPUT 
        
        LEA DX, CHOOSE_SYMBOL ;Choose the symbol Player 1 wants to play with (X/O):
        MOV AH, 9
        INT 21H       
        
        MOV AH, 1 ; TAKING INPUT FOR SYMBOL
        INT 21H                    
        mov one, AL
        MOV SYMBOL, AL
                      
        CALL NEW_LINE
                              
        ;--------------
        ;CHECKING FOR WRONG SYMBOL
        CALL CHECK_WRONG_SYMBOL
        ;--------------
        
        ;-----------------------       
        ;EXPLICIT LOOP
        BACK4:
        MOV CX, 9 ; CX = NO. OF MOVES = 9  
        INPUT:
            
            LEA DX, PLAYER ;Player No.:
            MOV AH, 9
            INT 21H        
            
            ;CHANGE PLAYER NO.
            CMP PLAYER_NO, 31H
            JE CHANGE_PLAYER_TO_2
            CMP PLAYER_NO, 32H
            JE CHANGE_PLAYER_TO_1 
              
            BACK1:
            MOV DL, PLAYER_NO ;WRITES PLAYER NO.    
            MOV AH, 2
            INT 21H  
                    
            CALL NEW_LINE                    
            
            LEA DX, ENTER_INDEX ;Enter index no.:  
            MOV AH, 9
            INT 21H  
            
            ;TAKE INPUT OF INDEX NO.
            MOV AH, 1 ;INPUT IS SAVED IN AL
            INT 21H 
            MOV INDEX, AL  
                     
            CALL NEW_LINE                     
                     
            ;UPDATE & DRAW THE GRID AFTER INDEX INPUT         
            CALL UPDATE_GRID  
            CALL DRAW_GRID  
            
            CALL CHECK_WINNER  ; <-- Check for winner after each move 
            ;CALL CHECK_GRID_FULL 
            CALL CHECK_GRID_FULL
            
            ;SYMBOL SWAPPED FOR THE NEXT TURN
            CMP SYMBOL, 'X'
            JE SWAP_SYMBOL_TO_O
            CMP SYMBOL, 'O'
            JE SWAP_SYMBOL_TO_X
            BACK3:
            LOOP INPUT
           
             
            
        JMP EXIT  
        ;-----------------------   
           
               
               
           
           
           
           
              
              
        ;BLOCKS & FUNCTIONS DECLARED FROM HERE ONWARDS 
         
        DRAW_GRID:  
        
        ;----------------------- 
        
        ;LEA DX, LINE1
        ;CALL PRINT    ;INCLUDE REFERENCE FOR CALL & RET
        
        ;LINE1
        ;-------------
        LEA DX, SPACE
        MOV AH, 9
        INT 21H 
        
        MOV DL, I1
        MOV AH, 2
        INT 21H   

        MOV DL, VERTICAL
        MOV AH, 2
        INT 21H  
        
        MOV DL, I2
        MOV AH, 2
        INT 21H   

        MOV DL, VERTICAL
        MOV AH, 2
        INT 21H 
        
        MOV DL, I3
        MOV AH, 2
        INT 21H  
        ;-------------
        
        CALL NEW_LINE     
        
        LEA DX, LINE2
        CALL PRINT   
        
        CALL NEW_LINE
        
        ;LEA DX, LINE1
        ;CALL PRINT   
        
        ;LINE3
        ;-------------
        LEA DX, SPACE
        MOV AH, 9
        INT 21H 
        
        MOV DL, I4
        MOV AH, 2
        INT 21H   

        MOV DL, VERTICAL
        MOV AH, 2
        INT 21H  
        
        MOV DL, I5
        MOV AH, 2
        INT 21H   

        MOV DL, VERTICAL
        MOV AH, 2
        INT 21H 
        
        MOV DL, I6
        MOV AH, 2
        INT 21H  
        ;-------------
        
        CALL NEW_LINE
        
        LEA DX, LINE2
        CALL PRINT   
        
        CALL NEW_LINE
        
        ;LEA DX, LINE1
        ;CALL PRINT   
        
        ;LINE5
        ;-------------
        LEA DX, SPACE
        MOV AH, 9
        INT 21H 
        
        MOV DL, I7
        MOV AH, 2
        INT 21H   

        MOV DL, VERTICAL
        MOV AH, 2
        INT 21H  
        
        MOV DL, I8
        MOV AH, 2
        INT 21H   

        MOV DL, VERTICAL
        MOV AH, 2
        INT 21H 
        
        MOV DL, I9
        MOV AH, 2
        INT 21H  
        ;-------------
                     
        CALL NEW_LINE
        RET  
         
        PRINT:
        MOV AH, 9
        INT 21H
        RET
          
        NEW_LINE:
        ;LINE FEED
        MOV DL, 0AH
        MOV AH, 2
        INT 21H 
        ;CARRIAGE RETURN
        MOV DL, 0DH
        MOV AH, 2
        INT 21H 
        RET    
        
        CHANGE_PLAYER_TO_1:
        MOV PLAYER_NO, 31H
        JMP BACK1
        
        CHANGE_PLAYER_TO_2:
        MOV PLAYER_NO, 32H
        JMP BACK1 
        
        SWAP_SYMBOL_TO_X:
        MOV SYMBOL, 'X'
        JMP BACK3        
        
        SWAP_SYMBOL_TO_O:
        MOV SYMBOL, 'O'
        JMP BACK3 
        
        UPDATE_GRID:  
        BACK5:
        CMP INDEX, 31H
        JE UPDATE_AT_1
        
        CMP INDEX, 32H
        JE UPDATE_AT_2
        
        CMP INDEX, 33H
        JE UPDATE_AT_3
        
        CMP INDEX, 34H
        JE UPDATE_AT_4
        
        CMP INDEX, 35H
        JE UPDATE_AT_5
        
        CMP INDEX, 36H
        JE UPDATE_AT_6
        
        CMP INDEX, 37H
        JE UPDATE_AT_7
        
        CMP INDEX, 38H
        JE UPDATE_AT_8
        
        CMP INDEX, 39H
        JE UPDATE_AT_9
        
        ;IF WRONG INDEX INPUT IS GIVEN
        CALL WRONG_INDEX_INPUT
        CALL UPDATE_GRID
        
        BACK2:
        RET   
        
        ;UPDATE SYMBOL IN THE CORRESPONDING INDEX
        ;-------------------------------------- 
        UPDATE_AT_1:      
        CMP I1, 'X'
        JE ALREADY_HAS_INPUT  
        CMP I1, 'O'
        JE ALREADY_HAS_INPUT
        MOV BL, SYMBOL
        MOV I1, BL
        JMP BACK2  
        
        UPDATE_AT_2:
        CMP I2, 'X'
        JE ALREADY_HAS_INPUT  
        CMP I2, 'O'
        JE ALREADY_HAS_INPUT
        MOV BL, SYMBOL
        MOV I2, BL
        JMP BACK2
        
        UPDATE_AT_3: 
        CMP I3, 'X'
        JE ALREADY_HAS_INPUT  
        CMP I3, 'O'
        JE ALREADY_HAS_INPUT
        MOV BL, SYMBOL
        MOV I3, BL
        JMP BACK2
        
        UPDATE_AT_4: 
        CMP I4, 'X'
        JE ALREADY_HAS_INPUT  
        CMP I4, 'O'
        JE ALREADY_HAS_INPUT
        MOV BL, SYMBOL
        MOV I4, BL
        JMP BACK2
        
        UPDATE_AT_5: 
        CMP I5, 'X'
        JE ALREADY_HAS_INPUT  
        CMP I5, 'O'
        JE ALREADY_HAS_INPUT
        MOV BL, SYMBOL
        MOV I5, BL
        JMP BACK2  
        
        UPDATE_AT_6:  
        CMP I6, 'X'
        JE ALREADY_HAS_INPUT  
        CMP I6, 'O'
        JE ALREADY_HAS_INPUT 
        MOV BL, SYMBOL
        MOV I6, BL
        JMP BACK2
        
        UPDATE_AT_7: 
        CMP I7, 'X'
        JE ALREADY_HAS_INPUT  
        CMP I7, 'O'
        JE ALREADY_HAS_INPUT 
        MOV BL, SYMBOL
        MOV I7, BL
        JMP BACK2
        
        UPDATE_AT_8: 
        CMP I8, 'X'
        JE ALREADY_HAS_INPUT  
        CMP I8, 'O'
        JE ALREADY_HAS_INPUT
        MOV BL, SYMBOL
        MOV I8, BL
        JMP BACK2   
        
        UPDATE_AT_9: 
        CMP I9, 'X'
        JE ALREADY_HAS_INPUT  
        CMP I9, 'O'
        JE ALREADY_HAS_INPUT
        MOV BL, SYMBOL
        MOV I9, BL
        JMP BACK2     
        ;-------------------------------------- 
        
        WRONG_INDEX_INPUT:
        LEA DX, WRONG_INDEX_TEXT ;The index input is wrong, please re-enter. --> 
        MOV AH, 9
        INT 21H  
        
        ;TAKE INPUT OF INDEX NO.
        MOV AH, 1 ;INPUT IS SAVED IN AL
        INT 21H 
        MOV INDEX, AL  
                 
        CALL NEW_LINE
        RET
        
        CHECK_WRONG_SYMBOL:
        CMP SYMBOL, 'X'
        JE BACK4
        
        CMP SYMBOL, 'O'
        JE BACK4

        ;WRONG SYMBOL INPUT 
        LEA DX, WRONG_SYMBOL_TEXT ;The symbol input is wrong, please re-enter. --> 
        MOV AH, 9
        INT 21H  
        
        ;TAKE INPUT OF SYMBOL
        MOV AH, 1 ;INPUT IS SAVED IN AL
        INT 21H 
        MOV SYMBOL, AL
        mov one, al                 ;Naf  
                 
        CALL NEW_LINE
        
        CALL CHECK_WRONG_SYMBOL
        
        RET 
        
        ;IF ALREADY 'X' OR 'O' PRESENT, THIS MEANS SECOND TIME THIS INDEX IS BEING CHOSEN, WHICH IS INVALID
        ALREADY_HAS_INPUT:
        LEA DX, INPUT_PRESENT ;Input has already been placed in this index earlier. Please re-enter index. -->
        MOV AH, 9
        INT 21H
        
        ;TAKE INPUT OF INDEX NO.
        MOV AH, 1 ;INPUT IS SAVED IN AL
        INT 21H 
        MOV INDEX, AL  
                 
        CALL NEW_LINE
        JMP BACK5  
        
    CHECK_WINNER:
        ; First row check (I1, I2, I3)
        MOV AL, I1
        MOV BL, I2
        MOV DL, I3
        CALL CHECK_TRIAD

        ; Second row check (I4, I5, I6)
        MOV AL, I4
        MOV BL, I5
        MOV DL, I6
        CALL CHECK_TRIAD

        ; Third row check (I7, I8, I9)
        MOV AL, I7
        MOV BL, I8
        MOV DL, I9
        CALL CHECK_TRIAD

        ; First column check (I1, I4, I7)
        MOV AL, I1
        MOV BL, I4
        MOV DL, I7
        CALL CHECK_TRIAD

        ; Second column check (I2, I5, I8)
        MOV AL, I2
        MOV BL, I5
        MOV DL, I8
        CALL CHECK_TRIAD

        ; Third column check (I3, I6, I9)
        MOV AL, I3
        MOV BL, I6
        MOV DL, I9
        CALL CHECK_TRIAD

        ; Diagonal (I1, I5, I9)
        MOV AL, I1
        MOV BL, I5
        MOV CL, I9
        CALL CHECK_TRIAD

        ; Anti-diagonal (I3, I5, I7)
        MOV AL, I3
        MOV BL, I5
        MOV DL, I7
        CALL CHECK_TRIAD

        ; If no winner, continue game
        RET

    CHECK_TRIAD:
        CMP AL, BL
        JNE NO_WIN
        CMP BL, DL
        JNE NO_WIN
        CMP Dl, 'X'
        JE WONX
        CMP DL, 'O'
        JE WONO

    NO_WIN:
        RET

        
            
       WONX:
           
                    
            LEA DX, W1
            MOV AH, 9
            INT 21H
                   
            CMP one, "X"
            JE print1
             
            MOV DL, 32h
            MOV AH, 2
            INT 21H
            jmp print2
                  
            print1:       
            mov DL, 31h
            MOV AH, 2
            INT 21H
            
            print2:
            LEA DX, W2
            MOV AH, 9
            INT 21H
            jmp EXIT
            
       WONO:
           
                    
            LEA DX, W1
            MOV AH, 9
            INT 21H
                   
            CMP one, "O"
            JE print3
             
            mov dl, 32h
            MOV AH, 2
            INT 21H
            jmp print4
                  
            print3:       
            mov dl, 31h
            MOV AH, 2
            INT 21H
            
            print4:
            LEA DX, W2
            MOV AH, 9
            INT 21H
            jmp EXIT  
            
    
    CHECK_GRID_FULL:
        MOV CX, 9  ; Total number of cells
        MOV SI, OFFSET I1  ; Start at the first cell
        XOR DI, DI  ; DI will count how many cells are filled ('X' or 'O')

    CHECK_NEXT_CELL:
        CMP BYTE PTR [SI], 'X'  ; Check if the cell contains 'X'
        JE INCREMENT_COUNTER
        CMP BYTE PTR [SI], 'O'  ; Check if the cell contains 'O'
        JE INCREMENT_COUNTER

        ; If this cell is not 'X' or 'O', the grid is not full
        JMP GRID_NOT_FULL

    INCREMENT_COUNTER:
        INC DI  ; Increment filled-cell counter
        INC SI  ; Move to the next cell in memory

        ; Check if all cells have been checked
        LOOP CHECK_NEXT_CELL

        ; If the counter reaches 9, all cells are filled
        CMP DI, 9
        JE GRID_FULL
        JMP GRID_NOT_FULL

    GRID_FULL:
        LEA DX, TIE  ; Load message "The game is a tie!"
        MOV AH, 9
        INT 21H
        JMP EXIT  ; Assuming EXIT properly exits the game

    GRID_NOT_FULL:
        RET  ; Return control if grid is not full

        
        EXIT:
        
        CALL NEW_LINE
        
        LEA DX, GAME_FINISHED ;GAME OVER
        MOV AH, 9
        INT 21H 
        
        MOV AX, 4C00H
        INT 21H
    MAIN ENDP
    END MAIN