; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
;  
; By agreeing to this license you and any business entity you represent are 
; legally bound to the AllBinary Open License Version 1 legal agreement. 
;  
; You may obtain the AllBinary Open License Version 1 legal agreement from 
; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;  
; Created By: Travis Berthelot 
;   
; Generated Code Do Not Modify
; package org.allbinary.emulator.device
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_index_of java_trim java_new_string java_string_call java_parse_int])
(defclass TrueTypeFontUtilBase []
  (defn _init_fields [self]
    (import javax.microedition.lcdui.Font [Font])
    (when (not-in "shortPattern" (vars self))
      (setv self.shortPattern None))
    (setv self.patternAsBytes [32 48 49 50 51 52 53 54 55 56 57 65 66 32 32 32 67 68 69 70 71 72 73 74 75 76 77 78 79 32 32 32 80 81 82 83 84 85 86 87 88 89 90 97 98 32 32 32 99 100 101 102 103 104 105 106 107 108 109 110 111 32 32 32 112 113 114 115 116 117 118 119 120 121 122 46 63 32 32 32 33 36 37 96 (- (% (+ (int (- 62)) 128) 256) 128) (- (% (+ (int (- 84)) 128) 256) 128) (- (% (+ (int (- 62)) 128) 256) 128) (- (% (+ (int (- 84)) 128) 256) 128) 34 (- (% (+ (int (- 62)) 128) 256) 128) (- (% (+ (int (- 93)) 128) 256) 128) (- (% (+ (int (- 62)) 128) 256) 128) (- (% (+ (int (- 93)) 128) 256) 128) 94 38 42 40 32 32 32 41 95 43 45 61 91 93 123 125 59 39 35 58 32 32 32 64 126 44 47 60 62 92 124 (- (% (+ (int (- 62)) 128) 256) 128) (- (% (+ (int (- 82)) 128) 256) 128) (- (% (+ (int (- 62)) 128) 256) 128) (- (% (+ (int (- 82)) 128) 256) 128) (- (% (+ (int (- 62)) 128) 256) 128) (- (% (+ (int (- 87)) 128) 256) 128) (- (% (+ (int (- 62)) 128) 256) 128) (- (% (+ (int (- 87)) 128) 256) 128)])
    (setv self.pattern (java_new_string self.patternAsBytes))
    (setv self.charArray [0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x6f 0x50 0x56 0x6b 0x51 0x52 0x5a 0x6a 0x5c 0x60 0x5b 0x62 0x72 0x63 0x4b 0x73 0x1 0x2 0x3 0x4 0x5 0x6 0x7 0x8 0x9 0xa 0x6c 0x69 0x74 0x64 0x75 0x4c 0x70 0xb 0xc 0x10 0x11 0x12 0x13 0x14 0x15 0x16 0x17 0x18 0x19 0x1a 0x1b 0x1c 0x20 0x21 0x22 0x23 0x24 0x25 0x26 0x27 0x28 0x29 0x2a 0x65 0x76 0x66 0x59 0x61 0x53 0x2b 0x2c 0x30 0x31 0x32 0x33 0x34 0x35 0x36 0x37 0x38 0x39 0x3a 0x3b 0x3c 0x40 0x41 0x42 0x43 0x44 0x45 0x46 0x47 0x48 0x49 0x4a 0x67 0x77 0x68 0x71 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x58 0x0 0x0 0x0 0x0 0x0 0x7b 0x0 0x0 0x55 0x0 0x79 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0])
    (setv self._characterWidth (* [0] (len self.pattern)))
    (setv self.characterArray (* ["\x00"] 1))
    (setv self.size (len self.pattern))
    (setv self.lastCapIndex (self.pattern.find "Z"))
    (setv self.currentFont (Font.getDefaultFont))
    (when (not-in "scale" (vars self))
      (setv self.scale 0))
    (when (not-in "CELLS_PER_ROW" (vars self))
      (setv self.CELLS_PER_ROW 0))
    (when (not-in "fontSize" (vars self))
      (setv self.fontSize 0))
    (when (not-in "baseCharWidth" (vars self))
      (setv self.baseCharWidth 0))
    (when (not-in "cellSize" (vars self))
      (setv self.cellSize 0))
    (when (not-in "textureSize" (vars self))
      (setv self.textureSize 0))
    (when (not-in "actualCellsPerRow" (vars self))
      (setv self.actualCellsPerRow 0))
    None)
  (defn __init__ [self #^ int scale]
    (import org.allbinary.AvianUtil [AvianUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (__class__._init_fields self)
    (setv shortPattern (. (StringUtil.getInstance) EMPTY_STRING))
    (if (java_predicate AvianUtil "isAvian")
      (do
        (setv shortPatterAsByteArray [32 48 49 50 51 52 53 54 55 56 57 65 66 67 68 69 70 71 72 73 74 75 76 77 78 79 80 81 82 83 84 85 86 87 88 89 90 97 98 99 100 101 102 103 104 105 106 107 108 109 110 111 112 113 114 115 116 117 118 119 120 121 122 46 63 33 36 37 96 (- (% (+ (int (- 62)) 128) 256) 128) (- (% (+ (int (- 84)) 128) 256) 128) (- (% (+ (int (- 62)) 128) 256) 128) (- (% (+ (int (- 84)) 128) 256) 128) 34 (- (% (+ (int (- 62)) 128) 256) 128) (- (% (+ (int (- 93)) 128) 256) 128) (- (% (+ (int (- 62)) 128) 256) 128) (- (% (+ (int (- 93)) 128) 256) 128) 94 38 42 40 41 95 43 45 61 91 93 123 125 59 39 35 58 64 126 44 47 60 62 92 124 (- (% (+ (int (- 62)) 128) 256) 128) (- (% (+ (int (- 82)) 128) 256) 128) (- (% (+ (int (- 62)) 128) 256) 128) (- (% (+ (int (- 82)) 128) 256) 128) (- (% (+ (int (- 62)) 128) 256) 128) (- (% (+ (int (- 87)) 128) 256) 128) (- (% (+ (int (- 62)) 128) 256) 128) (- (% (+ (int (- 87)) 128) 256) 128)])
        (setv shortPattern (java_new_string shortPatterAsByteArray)))
      (do
        (setv shortPatterAsByteArray [32 48 49 50 51 52 53 54 55 56 57 65 66 67 68 69 70 71 72 73 74 75 76 77 78 79 80 81 82 83 84 85 86 87 88 89 90 97 98 99 100 101 102 103 104 105 106 107 108 109 110 111 112 113 114 115 116 117 118 119 120 121 122 46 63 33 36 37 96 (- (% (+ (int (- 62)) 128) 256) 128) (- (% (+ (int (- 84)) 128) 256) 128) 34 (- (% (+ (int (- 62)) 128) 256) 128) (- (% (+ (int (- 93)) 128) 256) 128) 94 38 42 40 41 95 43 45 61 91 93 123 125 59 39 35 58 64 126 44 47 60 62 92 124 (- (% (+ (int (- 62)) 128) 256) 128) (- (% (+ (int (- 82)) 128) 256) 128) (- (% (+ (int (- 62)) 128) 256) 128) (- (% (+ (int (- 87)) 128) 256) 128)])
        (setv shortPattern (java_new_string shortPatterAsByteArray))))
    (setv self.shortPattern shortPattern)
    (setv self.scale scale)
    (setv self.CELLS_PER_ROW 16)
    (setv self.fontSize (if (and (<= (setx _jw (* (+ 20 6) self.scale)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv self.baseCharWidth (if (and (<= (setx _jw (+ self.fontSize (* 6 self.scale))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv self.cellSize (if (and (<= (setx _jw (+ self.fontSize (* 6 self.scale))) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))
    (setv self.textureSize (self.getAsTextureSize (if (and (<= (setx _jw (* self.CELLS_PER_ROW self.cellSize)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000))))
    (setv self.actualCellsPerRow (java_idiv self.textureSize self.cellSize))
    None)
  (defn getAsTextureSize [self #^ int textureSize]
    (cond
      (<= textureSize 64)
        (setv textureSize 64)
      (<= textureSize 128)
        (setv textureSize 128)
      (<= textureSize 256)
        (setv textureSize 256)
      (<= textureSize 512)
        (setv textureSize 512)
      (<= textureSize 1024)
        (setv textureSize 1024))
    (return textureSize))
  (defn getCellSize [self #^ int cellSize]
    (cond
      (<= cellSize 16)
        (setv cellSize 16)
      (<= cellSize 32)
        (setv cellSize 32)
      (<= cellSize 64)
        (setv cellSize 64)
      (<= cellSize 128)
        (setv cellSize 128)
      (<= cellSize 256)
        (setv cellSize 256))
    (return cellSize))
  (defn getYOffset [self]
    (return (if (and (<= (setx _jw (* (- self.scale 1) self.cellSize)) 1073741823) (>= _jw (- 1073741823))) _jw (- (& (+ _jw 0x80000000) 0xffffffff) 0x80000000)))))

; from javax.microedition.lcdui.Font import Font
; from org.allbinary.AvianUtil import AvianUtil
; from org.allbinary.logic.string.StringUtil import StringUtil

