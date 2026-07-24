; =========================================================
; Layer Visibility Automation - ZWCAD
; =========================================================
; AA = Show All Managed Layers
; ZZ = Freeze All Managed Layers
; 00 = Show All Layers
; 11 = Distribuição de Energia
; 22 = Iluminação Normal
; 33 = Iluminação de Segurança
; 44 = Tomadas
; 55 = Alimentação de Equipamentos
; 66 = Iluminação Normal - SIGNAL
; 77 = Iluminação de Segurança - SIGNAL
; 88 = SCIE
; 99 = ITED
; TT = Caminho Cabos Teto
; CC = Caminho Cabos Chão
; =========================================================

; =========================================================
; GROUP DEFINITIONS
; ---------------------------------------------------------
; You can edit Layer names here.
; Make sure the names match exactly to ones on your dwg.
; Example: For lightning, if you use the layer name "02_iluminacao" and "02_comandosiluminacao", write it as follows:
; (setq c22_ILUMINACAO_N
;   "02_iluminacao,02_comandosiluminacao")
; =========================================================
(setq c00_QE
  "QE")

(setq c11_POWER
  "POWER")

(setq c22_ILUMINACAO_N
  "LIGHTNING")

(setq c33_ILUMINACAO_S
  "SEC_LIGHTNING")

(setq c44_TOMADAS
  "TOMADAS")

(setq c55_EQUIPAMENTOS
  "EQUIP")

(setq c66_ILUMINACAO_N_SIGNAL
  "DALI,KNX")

(setq c77_ILUMINACAO_S_SIGNAL
  "S_DALI,S_KNX,S_Telecomando")
  
(setq c88_SCIE
  "SCIE")

(setq c99_ITED
  "ITED")

(setq cTT_CABOS_TETO
  "TT")

(setq cCC_CABOS_CHAO
  "CC")

(setq AA_ALL
  (strcat
    c00_QE "," c11_POWER ","
    c22_ILUMINACAO_N "," c33_ILUMINACAO_S ","
    c44_TOMADAS "," c55_EQUIPAMENTOS ","
    c66_ILUMINACAO_N_SIGNAL "," c77_ILUMINACAO_S_SIGNAL ","
    c88_SCIE "," c99_ITED ","
    cTT_CABOS_TETO "," cCC_CABOS_CHAO))

(setq ZZ_FRZALL
  (strcat
    c00_QE "," c11_POWER ","
    c22_ILUMINACAO_N "," c33_ILUMINACAO_S ","
    c44_TOMADAS "," c55_EQUIPAMENTOS ","
    c66_ILUMINACAO_N_SIGNAL "," c77_ILUMINACAO_S_SIGNAL ","
    c88_SCIE "," c99_ITED ","
    cTT_CABOS_TETO "," cCC_CABOS_CHAO))

; =========================================================
; HELPER FUNCTIONS
; =========================================================
(defun ThawManagedLayers ()
  (command "_.LAYER" "_THAW" AA_ALL "")
)

(defun FreezeManagedLayers ()
  (command "_.LAYER" "_FREEZE" ZZ_FRZALL "")
)

; =========================================================
; COMMAND 00 - SHOW ALL MANAGED LAYERS
; =========================================================
(defun c:00 ()
  (ThawManagedLayers)
  (command "_.REGEN")
  (princ))

; =========================================================
; COMMAND AA - SHOW ALL MANAGED LAYERS
; =========================================================
(defun c:AA ()
  (ThawManagedLayers)
  (command "_.REGEN")
  (princ))

; =========================================================
; COMMAND ZZ - FREEZE ALL MANAGED LAYERS
; =========================================================
(defun c:ZZ ()
  (FreezeManagedLayers)
  (command "_.REGEN")
  (princ))

; =========================================================
; COMMAND 11 - DISTRIBUIÇÃO DE ENERGIA
; =========================================================
(defun c:11 ()
  (FreezeManagedLayers)
  (command "_.LAYER" "_THAW" (strcat c00_QE "," c11_POWER) "")
  (command "_.REGEN")
  (princ))

; =========================================================
; COMMAND 22 - ILUMINAÇÃO NORMAL
; =========================================================
(defun c:22 ()
  (FreezeManagedLayers)
  (command "_.LAYER" "_THAW" (strcat c00_QE "," c22_ILUMINACAO_N) "")
  (command "_.REGEN")
  (princ))

; =========================================================
; COMMAND 33 - ILUMINAÇÃO SEGURANÇA
; =========================================================
(defun c:33 ()
  (FreezeManagedLayers)
  (command "_.LAYER" "_THAW" (strcat c00_QE "," c33_ILUMINACAO_S) "")
  (command "_.REGEN")
  (princ))

; =========================================================
; COMMAND 44 - TOMADAS
; =========================================================
(defun c:44 ()
  (FreezeManagedLayers)
  (command "_.LAYER" "_THAW" (strcat c00_QE "," c44_TOMADAS) "")
  (command "_.REGEN")
  (princ))

; =========================================================
; COMMAND 55 - ALIMENTAÇÃO EQUIPAMENTOS
; =========================================================
(defun c:55 ()
  (FreezeManagedLayers)
  (command "_.LAYER" "_THAW" (strcat c00_QE "," c55_EQUIPAMENTOS) "")
  (command "_.REGEN")
  (princ))

; =========================================================
; COMMAND 66 - ILUMINAÇÃO NORMAL SIGNAL
; =========================================================
(defun c:66 ()
  (FreezeManagedLayers)
  (command "_.LAYER" "_THAW" (strcat c00_QE "," c66_ILUMINACAO_N_SIGNAL) "")
  (command "_.REGEN")
  (princ))

; =========================================================
; COMMAND 77 - ILUMINAÇÃO SEGURANÇA SIGNAL
; =========================================================
(defun c:77 ()
  (FreezeManagedLayers)
  (command "_.LAYER" "_THAW" (strcat c00_QE "," c77_ILUMINACAO_S_SIGNAL) "")
  (command "_.REGEN")
  (princ))

; =========================================================
; COMMAND 88 - SCIE
; =========================================================
(defun c:88 ()
  (FreezeManagedLayers)
  (command "_.LAYER" "_THAW" c88_SCIE "")
  (command "_.REGEN")
  (princ))

; =========================================================
; COMMAND 99 - ITED
; =========================================================
(defun c:99 ()
  (FreezeManagedLayers)
  (command "_.LAYER" "_THAW" c99_ITED "")
  (command "_.REGEN")
  (princ))

; =========================================================
; COMMAND TT - CAMINHO CABOS TETO
; =========================================================
(defun c:TT ()
  (FreezeManagedLayers)
  (command "_.LAYER" "_THAW" cTT_CABOS_TETO "")
  (command "_.REGEN")
  (princ))

; =========================================================
; COMMAND CC - CAMINHO CABOS CHÃO
; =========================================================
(defun c:CC ()
  (FreezeManagedLayers)
  (command "_.LAYER" "_THAW" cCC_CABOS_CHAO "")
  (command "_.REGEN")
  (princ))

; =========================================================
; LOAD MESSAGE
; =========================================================

(princ "\nAA = Show All Managed Layers")
(princ "\nZZ = Freeze All Managed Layers")
(princ "\n00 = Show All Layers")
(princ "\n11 = Distribuição de Energia")
(princ "\n22 = Iluminação Normal")
(princ "\n33 = Iluminação de Segurança")
(princ "\n44 = Tomadas")
(princ "\n55 = Alimentação de Equipamentos")
(princ "\n66 = Iluminação Normal - SIGNAL")
(princ "\n77 = Iluminação de Segurança - SIGNAL")
(princ "\n88 = SCIE")
(princ "\n99 = ITED")
(princ "\nTT = Caminho Cabos Teto")
(princ "\nCC = Caminho Cabos Chão")

(princ "\n\nCommands loaded: AA ZZ 00 11 22 33 44 55 66 77 88 99 TT CC")
(princ)