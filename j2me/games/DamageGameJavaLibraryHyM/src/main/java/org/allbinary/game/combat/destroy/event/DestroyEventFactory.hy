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
; package org.allbinary.game.combat.destroy.event
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import org.allbinary.logic.util.event.AllBinaryEventObjectFactoryInterface [AllBinaryEventObjectFactoryInterface])
(defclass DestroyEventFactory [AllBinaryEventObjectFactoryInterface]
  (defn _init_fields [self]
    (when (not-in "combatGameCanvas" (vars self))
      (setv self.combatGameCanvas None))
    None)
  (defn __init__ [self #^ AllBinaryGameCanvas combatGameCanvas]
    (import org.allbinary.game.displayable.canvas.AllBinaryGameCanvas [AllBinaryGameCanvas])
    (__class__._init_fields self)
    (setv self.combatGameCanvas combatGameCanvas)
    None)
  (defn getInstance [self]
    (import org.allbinary.game.combat.destroy.event.DestroyedEvent [DestroyedEvent])
    (import org.allbinary.logic.util.event.AllBinaryEventObject [AllBinaryEventObject])
    (return (DestroyedEvent self.combatGameCanvas))))

; from org.allbinary.game.displayable.canvas.AllBinaryGameCanvas import AllBinaryGameCanvas
; from org.allbinary.logic.util.event.AllBinaryEventObject import AllBinaryEventObject

