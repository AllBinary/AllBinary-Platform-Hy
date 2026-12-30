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
; package org.allbinary.game.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PlatformKeyFactory []
  (setv #^ object instance None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (is PlatformKeyFactory.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv PlatformKeyFactory.instance (PlatformKeyFactory)))
    (return PlatformKeyFactory.instance))
  (defn getString [self #^ int keyCode]
    (import org.allbinary.game.input.J2MEGameKey [J2MEGameKey])
    (return (J2MEGameKey.getString keyCode)))
  (defn isSubmission [self #^ Input input]
    (import org.allbinary.game.input.J2MEKeyFactory [J2MEKeyFactory])
    (return (. (J2MEKeyFactory.getInstance) (isSubmission input))))
  (defn isDelete [self #^ Input input]
    (import org.allbinary.game.input.J2MEKeyFactory [J2MEKeyFactory])
    (return (. (J2MEKeyFactory.getInstance) (isDelete input))))
  (defn isBackSpace [self #^ Input input]
    (import org.allbinary.game.input.J2MEKeyFactory [J2MEKeyFactory])
    (return (. (J2MEKeyFactory.getInstance) (isBackSpace input))))
  (defn isLeft [self #^ Input input]
    (import org.allbinary.game.input.J2MEKeyFactory [J2MEKeyFactory])
    (return (. (J2MEKeyFactory.getInstance) (isLeft input))))
  (defn isRight [self #^ Input input]
    (import org.allbinary.game.input.J2MEKeyFactory [J2MEKeyFactory])
    (return (. (J2MEKeyFactory.getInstance) (isRight input))))
  (defn isUp [self #^ Input input]
    (import org.allbinary.game.input.J2MEKeyFactory [J2MEKeyFactory])
    (return (. (J2MEKeyFactory.getInstance) (isUp input))))
  (defn isDown [self #^ Input input]
    (import org.allbinary.game.input.J2MEKeyFactory [J2MEKeyFactory])
    (return (. (J2MEKeyFactory.getInstance) (isDown input))))
  (defn isEnter [self #^ Input input]
    (import org.allbinary.game.input.J2MEKeyFactory [J2MEKeyFactory])
    (return (. (J2MEKeyFactory.getInstance) (isEnter input)))))

; from org.allbinary.logic.NullUtil import NullUtil
(defn _PlatformKeyFactory_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static PlatformKeyFactory "instance" _PlatformKeyFactory_instance)

