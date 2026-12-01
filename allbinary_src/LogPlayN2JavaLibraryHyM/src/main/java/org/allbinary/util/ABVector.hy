; 
; AllBinary Open License Version 1 
; Copyright (c) 2026 AllBinary 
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
; package org.allbinary.util
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_equals])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.util.Vector [Vector])
(defclass [java_inherited_overloads] ABVector [Vector]
  (defn __init__ [self]
    (. (super) (__init__))
    None)
  (defn ensureCapacity [self minCapacity]
    (java_super_call (super) "ensureCapacity" minCapacity)
    None)
  (defn capacity [self]
    (return (java_super_call (super) "capacity")))
  (defn size [self]
    (return (java_super_call (super) "size")))
  (defn isEmpty [self]
    (return (java_super_call (super) "isEmpty")))
  (defn contains [self obj]
    (return (java_super_call (super) "contains" obj)))
  (defn indexOf [self obj]
    (return (java_super_call (super) "indexOf" obj)))
  (defn lastIndexOf [self obj]
    (return (java_super_call (super) "lastIndexOf" obj)))
  (defn elementAt [self index]
    (return (java_super_call (super) "elementAt" index)))
  (defn firstElement [self]
    (return (java_super_call (super) "firstElement")))
  (defn lastElement [self]
    (return (java_super_call (super) "lastElement")))
  (defn setElementAt [self obj index]
    (java_super_call (super) "setElementAt" obj index)
    None)
  (defn removeElementAt [self index]
    (java_super_call (super) "removeElementAt" index)
    None)
  (defn addElement [self obj]
    (java_super_call (super) "addElement" obj)
    None)
  (defn insertElementAt [self obj index]
    (java_super_call (super) "insertElementAt" obj index)
    None)
  (defn removeElement [self obj]
    (return (java_super_call (super) "removeElement" obj)))
  (defn removeAllElements [self]
    (java_super_call (super) "removeAllElements")
    None)
  (defn clone [self]
    (return (java_super_call (super) "clone")))
  (defn toArray [self]
    (return (java_super_call (super) "toArray")))
  (defn set [self index element]
    (return (java_super_call (super) "set" index element)))
  (defn add_j1 [self element]
    (return (java_super_call (super) "add" element)))
  (defn remove_j1_1 [self obj]
    (return (java_super_call (super) "remove" obj)))
  (defn add_j2 [self index element]
    (java_super_call (super) "add" index element)
    None)
  (defn add [self #* args]
    (setv implementation (__class__.__dict__.get (+ "add_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (add #* args))))
  (defn remove_j1_2 [self index]
    (return (java_super_call (super) "remove" index)))
  (defn remove [self #* args]
    (when (and (= (len args) 1) True)
      (return ((. (get __class__.__dict__ "remove_j1_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 1)
      (return ((. (get __class__.__dict__ "remove_j1_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "remove_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (remove #* args))))
  (defn clear [self]
    (java_super_call (super) "clear")
    None)
  (defn equals [self obj]
    (return (java_super_call (super) "equals" obj)))
  (defn __eq__ [self other]
    (return (self.equals other)))
  (defn hashCode [self]
    (return (java_super_call (super) "hashCode")))
  (defn __hash__ [self]
    (return (self.hashCode)))
  (defn toString [self]
    (return (java_super_call (super) "toString")))
  (defn __str__ [self]
    (return (self.toString)))
  (defn removeRange [self fromIndex toIndex]
    (java_super_call (super) "removeRange" fromIndex toIndex)
    None))

; from jsinterop.annotations.JsType import JsType

