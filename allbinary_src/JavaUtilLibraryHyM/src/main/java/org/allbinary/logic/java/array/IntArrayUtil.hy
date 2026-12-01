;
; AllBinary Open License Version 1
; Copyright (c) 2011 AllBinary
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
; package org.allbinary.logic.java.array
(import __future__ [annotations])
(defclass IntArrayUtil []
  (defn __init__ [self]
    None)
  (defn [staticmethod] toString_j1_1 [array]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (for [index (range 0 (len array))]
      (stringBuffer.appendint (get array index))
      (when (< index (len array))
        (stringBuffer.append ", ")))
    (return (str stringBuffer)))
  (defn [staticmethod] toString_j1_2 [array]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (for [index (range 0 (len array))]
      (stringBuffer.append "{")
      (for [index2 (range 0 (len (get array index)))]
        (stringBuffer.appendint (int (get (get array index) index2)))
        (when (< index2 (- (len (get array index)) 1))
          (stringBuffer.append ", ")))
      (stringBuffer.append "}")
      (when (< index (- (len array) 1))
        (stringBuffer.append ", \n")))
    (return (str stringBuffer)))
  (defn [staticmethod] toString_j1_3 [array]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv stringBuffer (StringMaker))
    (for [index (range 0 (len array))]
      (stringBuffer.append "{")
      (for [index2 (range 0 (len (get array index)))]
        (stringBuffer.append "{")
        (for [index3 (range 0 (len (get (get array index) index2)))]
          (stringBuffer.appendint (int (get (get (get array index) index2) index3)))
          (when (< index3 (- (len (get (get array index) index2)) 1))
            (stringBuffer.append ", ")))
        (stringBuffer.append "}")
        (when (< index2 (- (len (get array index)) 1))
          (stringBuffer.append ", ")))
      (stringBuffer.append "}")
      (when (< index (- (len array) 1))
        (stringBuffer.append ", \n")))
    (return (str stringBuffer)))
  (defn [staticmethod] toString [#* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (isinstance (get args 0) list)))
      (return (IntArrayUtil.toString_j1_1 #* args)))
    (when (and (= (len args) 1) True (or (is (get args 0) None) (isinstance (get args 0) list)))
      (return (IntArrayUtil.toString_j1_2 #* args)))
    (when (= (len args) 1)
      (return (IntArrayUtil.toString_j1_3 #* args)))
    (return ((getattr IntArrayUtil (+ "toString_j" (str (len args)))) #* args))))

; from org.allbinary.logic.string.StringMaker import StringMaker

