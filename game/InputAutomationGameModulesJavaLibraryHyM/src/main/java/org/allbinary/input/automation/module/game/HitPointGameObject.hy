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
; package org.allbinary.input.automation.module.game
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.input.automation.module.game.MeteredGameObject [MeteredGameObject])
(import org.allbinary.input.automation.module.game.HitPointGameObjectInterface [HitPointGameObjectInterface])
(defclass [java_inherited_overloads] HitPointGameObject [#* (java_bases MeteredGameObject HitPointGameObjectInterface)]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "damaged" False))
    (. (vars self) (setdefault "closeDeath" False))
    (. (vars self) (setdefault "HP_LABEL" None))
    (. (vars self) (setdefault "IS_DAMAGED_LABEL" None))
    (. (vars self) (setdefault "IS_CLOSE_DEATH_LABEL" None))
    None)
  (defn _init_fields [self]
    (setv self.damaged False)
    (setv self.closeDeath False)
    (setv self.HP_LABEL "HP: ")
    (setv self.IS_DAMAGED_LABEL "isDamaged: ")
    (setv self.IS_CLOSE_DEATH_LABEL "isCloseDeath: ")
    None)
  (defn __init__ [self #^ (get list BufferedImage) bufferedImage #^ int minX #^ int maxX #^ int y]
    (__class__._java_defaults self)
    (. (super) (__init__ bufferedImage minX maxX y))
    (__class__._init_fields self)
    (if (< (float (get (self.getRatios) (- (len bufferedImage) 1))) 1.0)
      (self.setDamaged True)
      (self.setDamaged False))
    (if (> (float (get (self.getRatios) (- (len bufferedImage) 1))) 0.25)
      (setv self.closeDeath False)
      (setv self.closeDeath True))
    None)
  (defn isMoreThan [self #^ float aFloat]
    (if (> (float (get (self.getRatios) (- (len (self.getRatios)) 1))) aFloat)
      (return True)
      (return False))
    None)
  (defn isCloseDeath [self]
    (return self.closeDeath))
  (defn setCloseDeath [self #^ bool closeDeath]
    (setv self.closeDeath closeDeath)
    None)
  (defn isDamaged [self]
    (return self.damaged))
  (defn setDamaged [self #^ bool damaged]
    (setv self.damaged damaged)
    None)
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv commonSeps (CommonSeps.getInstance))
    (setv stringBuffer (StringMaker))
    (stringBuffer.append self.HP_LABEL)
    (stringBuffer.append (java_super_call (super) "toString"))
    (stringBuffer.append commonSeps.NEW_LINE)
    (stringBuffer.append self.IS_DAMAGED_LABEL)
    (stringBuffer.appendboolean (java_predicate self "isDamaged"))
    (stringBuffer.append commonSeps.NEW_LINE)
    (stringBuffer.append self.IS_CLOSE_DEATH_LABEL)
    (stringBuffer.appendboolean (java_predicate self "isCloseDeath"))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from java.awt.image.BufferedImage import BufferedImage
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps

