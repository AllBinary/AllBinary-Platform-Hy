; Generated Code Do Not Modify
; package org.allbinary.game.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PlatformKeyFactory []
  (setv #^ object instance None)
  (defn _init_fields [self]
    (setv self.androidKeyFactory (ActivityFractureControllerUtilFactory.getInstance))
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (import org.allbinary.logic.NullUtil [NullUtil])
    (when (= PlatformKeyFactory.instance (. (NullUtil.getInstance) NULL_OBJECT))
      (setv PlatformKeyFactory.instance (PlatformKeyFactory)))
    (return PlatformKeyFactory.instance))
  (defn getString [self keyCode]
    (import org.allbinary.game.input.AndroidGameKey [AndroidGameKey])
    (return (AndroidGameKey.getString keyCode)))
  (defn isSubmission [self input]
    (return (self.androidKeyFactory.isSubmission input)))
  (defn isDelete [self input]
    (return (self.androidKeyFactory.isDelete input)))
  (defn isBackSpace [self input]
    (return (self.androidKeyFactory.isBackSpace input)))
  (defn isLeft [self input]
    (return (self.androidKeyFactory.isLeft input)))
  (defn isRight [self input]
    (return (self.androidKeyFactory.isRight input)))
  (defn isUp [self input]
    (return (self.androidKeyFactory.isUp input)))
  (defn isDown [self input]
    (return (self.androidKeyFactory.isDown input)))
  (defn isEnter [self input]
    (return (self.androidKeyFactory.isEnter input))))

; from org.allbinary.logic.NullUtil import NullUtil
(import org.allbinary.game.input.ActivityFractureControllerUtilFactory [ActivityFractureControllerUtilFactory])
(defn _PlatformKeyFactory_instance []
  (import org.allbinary.logic.NullUtil [NullUtil])
  (return (. (NullUtil.getInstance) NULL_OBJECT)))

(lazy_static PlatformKeyFactory "instance" _PlatformKeyFactory_instance)

