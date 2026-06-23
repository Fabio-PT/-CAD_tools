; =========================================================
; Layer Visibility Automation - ZWCAD
; =========================================================
; 00 = Freeze All Managed Layers
; 11 = Distribuição de Energia
; 22 = Iluminação Normal
; 33 = Iluminação de Segurança
; 44 = Tomadas
; 55 = Alimentação de Equipamentos
; 66 = Iluminação Normal - DALI
; 77 = Iluminação de Segurança - DALI
; 88 = SCIE
; 99 = ITED
; TT = Caminho Cabos Teto
; CC = Caminho Cabos Chão
; XX = Show All Managed Layers
; =========================================================


; =========================================================
; GROUP DEFINITIONS
; =========================================================

; 00 - QE
(setq c00_QE
  "layer1,layer2,layer3" ; Replace with actual layer names to be managed
)

; 11 - Distribuição de Energia
(setq c11_POWER
  "layer1,layer2,layer3" ; Replace with actual layer names to be managed
)

; 22 - Iluminação Normal
(setq c22_ILUMINACAO_N
  "layer1,layer2,layer3" ; Replace with actual layer names to be managed
)

; 33 - Iluminação Segurança
(setq c33_ILUMINACAO_S
  "layer1,layer2,layer3" ; Replace with actual layer names to be managed
)

; 44 - Tomadas
(setq c44_TOMADAS
  "layer1,layer2,layer3" ; Replace with actual layer names to be managed
)

; 55 - Alimentação Equipamentos
(setq c55_EQUIPAMENTOS
  "layer1,layer2,layer3" ; Replace with actual layer names to be managed
)

; 66 - Iluminação Normal DALI
(setq c66_ILUMINACAO_N_DALI
  "layer1,layer2,layer3" ; Replace with actual layer names to be managed
)

; 77 - Iluminação Segurança DALI
(setq c77_ILUMINACAO_S_DALI
  "layer1,layer2,layer3" ; Replace with actual layer names to be managed
)

; 88 - SCIE
(setq c88_SCIE
  "layer1,layer2,layer3" ; Replace with actual layer names to be managed
)

; 99 - ITED
(setq c99_ITED
  "layer1,layer2,layer3" ; Replace with actual layer names to be managed
)

; TT - Caminho Cabos Teto
(setq cTT_CABOS_TETO
  "layer1,layer2,layer3" ; Replace with actual layer names to be managed
)

; CC - Caminho Cabos Chão
(setq cCC_CABOS_CHAO
  "layer1,layer2,layer3" ; Replace with actual layer names to be managed
)


; =========================================================
; COMMAND 00 - FREEZE ALL MANAGED LAYERS
; =========================================================

(defun c:00 ()
  (command "_.LAYER"
           "_FREEZE"
           (strcat
             c00_QE ","
             c11_POWER ","
             c22_ILUMINACAO_N ","
             c33_ILUMINACAO_S ","
             c44_TOMADAS ","
             c55_EQUIPAMENTOS ","
             c66_ILUMINACAO_N_DALI ","
             c77_ILUMINACAO_S_DALI ","
             c88_SCIE ","
             c99_ITED ","
             cTT_CABOS_TETO ","
             cCC_CABOS_CHAO)
           ""
  )
  (command "_.REGEN")
)


; =========================================================
; COMMAND 11 - DISTRIBUIÇÃO DE ENERGIA
; =========================================================

(defun c:11 ()
  (command "_.LAYER" "_THAW" (strcat c00_QE "," c11_POWER) "")
  (command "_.LAYER"
           "_FREEZE"
           (strcat
             c22_ILUMINACAO_N ","
             c33_ILUMINACAO_S ","
             c44_TOMADAS ","
             c55_EQUIPAMENTOS ","
             c66_ILUMINACAO_N_DALI ","
             c77_ILUMINACAO_S_DALI ","
             c88_SCIE ","
             c99_ITED ","
             cTT_CABOS_TETO ","
             cCC_CABOS_CHAO)
           ""
  )
  (command "_.REGEN")
)


; =========================================================
; COMMAND 22 - ILUMINAÇÃO NORMAL
; =========================================================

(defun c:22 ()
  (command "_.LAYER" "_THAW" (strcat c00_QE "," c22_ILUMINACAO_N) "")
  (command "_.LAYER"
           "_FREEZE"
           (strcat
             c11_POWER ","
             c33_ILUMINACAO_S ","
             c44_TOMADAS ","
             c55_EQUIPAMENTOS ","
             c66_ILUMINACAO_N_DALI ","
             c77_ILUMINACAO_S_DALI ","
             c88_SCIE ","
             c99_ITED ","
             cTT_CABOS_TETO ","
             cCC_CABOS_CHAO)
           ""
  )
  (command "_.REGEN")
)


; =========================================================
; COMMAND 33 - ILUMINAÇÃO SEGURANÇA
; =========================================================

(defun c:33 ()
  (command "_.LAYER" "_THAW" (strcat c00_QE "," c33_ILUMINACAO_S) "")
  (command "_.LAYER"
           "_FREEZE"
           (strcat
             c11_POWER ","
             c22_ILUMINACAO_N ","
             c44_TOMADAS ","
             c55_EQUIPAMENTOS ","
             c66_ILUMINACAO_N_DALI ","
             c77_ILUMINACAO_S_DALI ","
             c88_SCIE ","
             c99_ITED ","
             cTT_CABOS_TETO ","
             cCC_CABOS_CHAO)
           ""
  )
  (command "_.REGEN")
)


; =========================================================
; COMMAND 44 - TOMADAS
; =========================================================

(defun c:44 ()
  (command "_.LAYER" "_THAW" (strcat c00_QE "," c44_TOMADAS) "")
  (command "_.LAYER"
           "_FREEZE"
           (strcat
             c11_POWER ","
             c22_ILUMINACAO_N ","
             c33_ILUMINACAO_S ","
             c55_EQUIPAMENTOS ","
             c66_ILUMINACAO_N_DALI ","
             c77_ILUMINACAO_S_DALI ","
             c88_SCIE ","
             c99_ITED ","
             cTT_CABOS_TETO ","
             cCC_CABOS_CHAO)
           ""
  )
  (command "_.REGEN")
)


; =========================================================
; COMMAND 55 - ALIMENTAÇÃO EQUIPAMENTOS
; =========================================================

(defun c:55 ()
  (command "_.LAYER" "_THAW" (strcat c00_QE "," c55_EQUIPAMENTOS) "")
  (command "_.LAYER"
           "_FREEZE"
           (strcat
             c11_POWER ","
             c22_ILUMINACAO_N ","
             c33_ILUMINACAO_S ","
             c44_TOMADAS ","
             c66_ILUMINACAO_N_DALI ","
             c77_ILUMINACAO_S_DALI ","
             c88_SCIE ","
             c99_ITED ","
             cTT_CABOS_TETO ","
             cCC_CABOS_CHAO)
           ""
  )
  (command "_.REGEN")
)


; =========================================================
; COMMAND 66 - ILUMINAÇÃO NORMAL DALI
; =========================================================

(defun c:66 ()
  (command "_.LAYER" "_THAW" (strcat c00_QE "," c66_ILUMINACAO_N_DALI) "")
  (command "_.LAYER"
           "_FREEZE"
           (strcat
             c11_POWER ","
             c22_ILUMINACAO_N ","
             c33_ILUMINACAO_S ","
             c44_TOMADAS ","
             c55_EQUIPAMENTOS ","
             c77_ILUMINACAO_S_DALI ","
             c88_SCIE ","
             c99_ITED ","
             cTT_CABOS_TETO ","
             cCC_CABOS_CHAO)
           ""
  )
  (command "_.REGEN")
)


; =========================================================
; COMMAND 77 - ILUMINAÇÃO SEGURANÇA DALI
; =========================================================

(defun c:77 ()
  (command "_.LAYER" "_THAW" (strcat c00_QE "," c77_ILUMINACAO_S_DALI) "")
  (command "_.LAYER"
           "_FREEZE"
           (strcat
             c11_POWER ","
             c22_ILUMINACAO_N ","
             c33_ILUMINACAO_S ","
             c44_TOMADAS ","
             c55_EQUIPAMENTOS ","
             c66_ILUMINACAO_N_DALI ","
             c88_SCIE ","
             c99_ITED ","
             cTT_CABOS_TETO ","
             cCC_CABOS_CHAO)
           ""
  )
  (command "_.REGEN")
)


; =========================================================
; COMMAND 88 - SCIE
; =========================================================

(defun c:88 ()
  (command "_.LAYER" "_THAW" c88_SCIE "")
  (command "_.LAYER"
           "_FREEZE"
           (strcat
             c00_QE ","
             c11_POWER ","
             c22_ILUMINACAO_N ","
             c33_ILUMINACAO_S ","
             c44_TOMADAS ","
             c55_EQUIPAMENTOS ","
             c66_ILUMINACAO_N_DALI ","
             c77_ILUMINACAO_S_DALI ","
             c99_ITED ","
             cTT_CABOS_TETO ","
             cCC_CABOS_CHAO)
           ""
  )
  (command "_.REGEN")
)


; =========================================================
; COMMAND 99 - ITED
; =========================================================

(defun c:99 ()
  (command "_.LAYER" "_THAW" c99_ITED "")
  (command "_.LAYER"
           "_FREEZE"
           (strcat
             c00_QE ","
             c11_POWER ","
             c22_ILUMINACAO_N ","
             c33_ILUMINACAO_S ","
             c44_TOMADAS ","
             c55_EQUIPAMENTOS ","
             c66_ILUMINACAO_N_DALI ","
             c77_ILUMINACAO_S_DALI ","
             c88_SCIE ","
             cTT_CABOS_TETO ","
             cCC_CABOS_CHAO)
           ""
  )
  (command "_.REGEN")
)


; =========================================================
; COMMAND TT - CAMINHO CABOS TETO
; =========================================================

(defun c:TT ()
  (command "_.LAYER" "_THAW" cTT_CABOS_TETO "")
  (command "_.LAYER"
           "_FREEZE"
           (strcat
             c00_QE ","
             c11_POWER ","
             c22_ILUMINACAO_N ","
             c33_ILUMINACAO_S ","
             c44_TOMADAS ","
             c55_EQUIPAMENTOS ","
             c66_ILUMINACAO_N_DALI ","
             c77_ILUMINACAO_S_DALI ","
             c88_SCIE ","
             c99_ITED ","
             cCC_CABOS_CHAO)
           ""
  )
  (command "_.REGEN")
)


; =========================================================
; COMMAND CC - CAMINHO CABOS CHÃO
; =========================================================

(defun c:CC ()
  (command "_.LAYER" "_THAW" cCC_CABOS_CHAO "")
  (command "_.LAYER"
           "_FREEZE"
           (strcat
             c00_QE ","
             c11_POWER ","
             c22_ILUMINACAO_N ","
             c33_ILUMINACAO_S ","
             c44_TOMADAS ","
             c55_EQUIPAMENTOS ","
             c66_ILUMINACAO_N_DALI ","
             c77_ILUMINACAO_S_DALI ","
             c88_SCIE ","
             c99_ITED ","
             cTT_CABOS_TETO)
           ""
  )
  (command "_.REGEN")
)


; =========================================================
; COMMAND XX - SHOW ALL MANAGED LAYERS
; =========================================================

(defun c:XX ()
  (command "_.LAYER"
           "_THAW"
           (strcat
             c00_QE ","
             c11_POWER ","
             c22_ILUMINACAO_N ","
             c33_ILUMINACAO_S ","
             c44_TOMADAS ","
             c55_EQUIPAMENTOS ","
             c66_ILUMINACAO_N_DALI ","
             c77_ILUMINACAO_S_DALI ","
             c88_SCIE ","
             c99_ITED ","
             cTT_CABOS_TETO ","
             cCC_CABOS_CHAO)
           ""
  )
  (command "_.REGEN")
)


; =========================================================
; LOAD MESSAGE
; =========================================================

(princ "\nCommands loaded: 00 11 22 33 44 55 66 77 88 99 TT CC XX")
(princ)