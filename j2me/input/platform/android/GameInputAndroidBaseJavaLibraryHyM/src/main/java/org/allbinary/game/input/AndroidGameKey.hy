; Generated Code Do Not Modify
; package org.allbinary.game.input
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.game.input.Input [Input])
(defclass [java_inherited_overloads] AndroidGameKey [Input]
  (defn __init__ [self keyCode name]
    (import org.allbinary.game.input.InputFactory [InputFactory])
    (. (super) (__init__ keyCode name))
    (setv inputFactory (InputFactory.getInstance))
    (setv (get inputFactory.inputIntegerArray (self.getId)) self)
    None)
  (defn toString [self]
    (return (+ "AndroidGameKey: " (java_super_call (super) "toString"))))
  (defn __str__ [self]
    (return (self.toString)))
  (defn [staticmethod] getString [keyCode]
    (import org.allbinary.game.input.InputFactory [InputFactory])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (setv input (. (InputFactory.getInstance) (getInstanceById keyCode)))
    (if (is-not input None)
      (return (input.getName))
      (return (. (StringUtil.getInstance) EMPTY_STRING)))
    None))

; from org.allbinary.logic.string.StringUtil import StringUtil

