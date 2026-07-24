; =========================================================
; Layer Visibility Automation - ZWCAD
; =========================================================
; AAA = Show All Managed Layers
; ZZZ = Freeze All Managed Layers
; 000 = Show All Layers
; 111 = Distribuição de Energia
; 222 = Iluminação Normal
; 333 = Iluminação de Segurança
; 444 = Tomadas
; 555 = Alimentação de Equipamentos
; 666 = Iluminação Normal - SIGNAL
; 777 = Iluminação de Segurança - SIGNAL
; 888 = SCIE
; 999 = ITED
; TTT = Caminho Cabos Teto
; CCC = Caminho Cabos Chão
; =========================================================

; =========================================================
; GROUP DEFINITIONS
; ---------------------------------------------------------
; You can edit Layer names here.
; Make sure the names match exactly to ones on your dwg.
; Example: For lightning, if you use the layer name "02_iluminacao" and "02_comandosiluminacao", write it as follows:
; (setq c222_ILUMINACAO_N
;   "02_iluminacao,02_comandosiluminacao")
; =========================================================
(setq c000_QE
  "QE")

(setq c111_POWER
  "POWER")

(setq c222_ILUMINACAO_N
  "LIGHTNING")

(setq c333_ILUMINACAO_S
  "SEC_LIGHTNING")

(setq c444_TOMADAS
  "TOMADAS")

(setq c555_EQUIPAMENTOS
  "EQUIP")

(setq c666_ILUMINACAO_N_SIGNAL
  "DALI,KNX")

(setq c777_ILUMINACAO_S_SIGNAL
  "S_DALI,S_KNX,S_Telecomando")
  
(setq c888_SCIE
  "SCIE")

(setq c999_ITED
  "ITED")

(setq cTTT_CABOS_TETO
  "TT")

(setq cCCC_CABOS_CHAO
  "CC")

(setq AAA_ALL
  (strcat
    c000_QE "," c111_POWER ","
    c222_ILUMINACAO_N "," c333_ILUMINACAO_S ","
    c444_TOMADAS "," c555_EQUIPAMENTOS ","
    c666_ILUMINACAO_N_SIGNAL "," c777_ILUMINACAO_S_SIGNAL ","
    c888_SCIE "," c999_ITED ","
    cTTT_CABOS_TETO "," cCCC_CABOS_CHAO))

(setq ZZZ_FRZALL
  (strcat
    c000_QE "," c111_POWER ","
    c222_ILUMINACAO_N "," c333_ILUMINACAO_S ","
    c444_TOMADAS "," c555_EQUIPAMENTOS ","
    c666_ILUMINACAO_N_SIGNAL "," c777_ILUMINACAO_S_SIGNAL ","
    c888_SCIE "," c999_ITED ","
    cTTT_CABOS_TETO "," cCCC_CABOS_CHAO))

; =========================================================
; HELPER FUNCTIONS
; =========================================================
(defun VPThawManagedLayers ()
  (command "_.VPLAYER" "_THAW" AAA_ALL "" "")
)

(defun VPFreezeManagedLayers ()
  (command "_.VPLAYER" "_FREEZE" ZZZ_FRZALL "" "")
)

; =========================================================
; COMMAND 000 - SHOW ALL MANAGED LAYERS
; =========================================================
(defun c:000 ()
  (VPThawManagedLayers)
  (command "_.REGEN")
  (princ))

; =========================================================
; COMMAND AAA - SHOW ALL MANAGED LAYERS
; =========================================================
(defun c:AAA ()
  (VPThawManagedLayers)
  (command "_.REGEN")
  (princ))

; =========================================================
; COMMAND ZZZ - FREEZE ALL MANAGED LAYERS
; =========================================================
(defun c:ZZZ ()
  (VPFreezeManagedLayers)
  (command "_.REGEN")
  (princ))

; =========================================================
; COMMAND 111 - DISTRIBUIÇÃO DE ENERGIA
; =========================================================
(defun c:111 ()
  (VPFreezeManagedLayers)
  (command "_.VPLAYER" "_THAW" (strcat c000_QE "," c111_POWER) "" "")
  (command "_.REGEN")
  (princ))

; =========================================================
; COMMAND 222 - ILUMINAÇÃO NORMAL
; =========================================================
(defun c:222 ()
  (VPFreezeManagedLayers)
  (command "_.VPLAYER" "_THAW" (strcat c000_QE "," c222_ILUMINACAO_N) "" "")
  (command "_.REGEN")
  (princ))

; =========================================================
; COMMAND 333 - ILUMINAÇÃO SEGURANÇA
; =========================================================
(defun c:333 ()
  (VPFreezeManagedLayers)
  (command "_.VPLAYER" "_THAW" (strcat c000_QE "," c333_ILUMINACAO_S) "" "")
  (command "_.REGEN")
  (princ))

; =========================================================
; COMMAND 444 - TOMADAS
; =========================================================
(defun c:444 ()
  (VPFreezeManagedLayers)
  (command "_.VPLAYER" "_THAW" (strcat c000_QE "," c444_TOMADAS) "" "")
  (command "_.REGEN")
  (princ))

; =========================================================
; COMMAND 555 - ALIMENTAÇÃO EQUIPAMENTOS
; =========================================================
(defun c:555 ()
  (VPFreezeManagedLayers)
  (command "_.VPLAYER" "_THAW" (strcat c000_QE "," c555_EQUIPAMENTOS) "" "")
  (command "_.REGEN")
  (princ))

; =========================================================
; COMMAND 666 - ILUMINAÇÃO NORMAL DALI
; =========================================================
(defun c:666 ()
  (VPFreezeManagedLayers)
  (command "_.VPLAYER" "_THAW" (strcat c000_QE "," c666_ILUMINACAO_N_SIGNAL) "" "")
  (command "_.REGEN")
  (princ))

; =========================================================
; COMMAND 777 - ILUMINAÇÃO SEGURANÇA DALI
; =========================================================
(defun c:777 ()
  (VPFreezeManagedLayers)
  (command "_.VPLAYER" "_THAW" (strcat c000_QE "," c777_ILUMINACAO_S_SIGNAL) "" "")
  (command "_.REGEN")
  (princ))

; =========================================================
; COMMAND 888 - SCIE
; =========================================================
(defun c:888 ()
  (VPFreezeManagedLayers)
  (command "_.VPLAYER" "_THAW" c888_SCIE "" "")
  (command "_.REGEN")
  (princ))

; =========================================================
; COMMAND 999 - ITED
; =========================================================
(defun c:999 ()
  (VPFreezeManagedLayers)
  (command "_.VPLAYER" "_THAW" c999_ITED "" "")
  (command "_.REGEN")
  (princ))

; =========================================================
; COMMAND TTT - CAMINHO CABOS TETO
; =========================================================
(defun c:TTT ()
  (VPFreezeManagedLayers)
  (command "_.VPLAYER" "_THAW" (strcat c000_QE "," cTTT_CABOS_TETO) "" "")
  (command "_.REGEN")
  (princ))

; =========================================================
; COMMAND CCC - CAMINHO CABOS CHÃO
; =========================================================
(defun c:CCC ()
  (VPFreezeManagedLayers)
  (command "_.VPLAYER" "_THAW" (strcat c000_QE "," cCCC_CABOS_CHAO) "" "")
  (command "_.REGEN")
  (princ))

; =========================================================
; LOAD MESSAGE
; =========================================================

(princ "\nAAA = Show All Managed Layers")
(princ "\nZZZ = Freeze All Managed Layers")
(princ "\n000 = Show All Layers")
(princ "\n111 = Distribuição de Energia")
(princ "\n222 = Iluminação Normal")
(princ "\n333 = Iluminação de Segurança")
(princ "\n444 = Tomadas")
(princ "\n555 = Alimentação de Equipamentos")
(princ "\n666 = Iluminação Normal - SIGNAL")
(princ "\n777 = Iluminação de Segurança - SIGNAL")
(princ "\n888 = SCIE")
(princ "\n999 = ITED")
(princ "\nTTT = Caminho Cabos Teto")
(princ "\nCCC = Caminho Cabos Chão")

(princ "\n\nCommands loaded: AAA ZZZ 000 111 222 333 444 555 666 777 888 999 TTT CCC")
(princ)