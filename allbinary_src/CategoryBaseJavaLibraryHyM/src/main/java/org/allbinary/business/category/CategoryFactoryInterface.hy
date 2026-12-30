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
; package org.allbinary.business.category
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
; Java interface
(defclass CategoryFactoryInterface []
  (defn getRootInstance_j0 [self]
    (raise (NotImplementedError)))
  (defn getRootInstance_j1 [self #^ AbPath categoryPath]
    (import org.allbinary.logic.io.path.AbPath [AbPath])
    (raise (NotImplementedError)))
  (defn getRootInstance [self #* args]
    (setv implementation (__class__.__dict__.get (+ "getRootInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getRootInstance #* args))))
  (defn getRootInstanceFromNode [self #^ Node node]
    (import org.w3c.dom.Node [Node])
    (raise (NotImplementedError)))
  (defn getInstance_j3_1 [self #^ CategoryInterface rootCategoryInterface #^ CategoryInterface parentCategoryInterface #^ str name]
    (raise (NotImplementedError)))
  (defn getInstance_j3_2 [self #^ CategoryInterface rootCategoryInterface #^ CategoryInterface parentCategoryInterface #^ Node node]
    (import org.w3c.dom.Node [Node])
    (raise (NotImplementedError)))
  (defn getInstance_j3_3 [self #^ CategoryInterface rootCategoryInterface #^ CategoryInterface parentCategoryInterface #^ HashMap categoryPropertiesHashMap]
    (import java.util.HashMap [HashMap])
    (raise (NotImplementedError)))
  (defn getInstance [self #* args]
    (when (and (= (len args) 3) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "CategoryInterface")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "CategoryInterface")))) (or (is (get args 2) None) (isinstance (get args 2) str)))
      (return ((. (get __class__.__dict__ "getInstance_j3_1") (__get__ self __class__)) #* args)))
    (when (and (= (len args) 3) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "CategoryInterface")))) (or (is (get args 1) None) (any (gfor base (. (type (get args 1)) __mro__) (= base.__name__ "CategoryInterface")))) (or (is (get args 2) None) (any (gfor base (. (type (get args 2)) __mro__) (= base.__name__ "Node")))))
      (return ((. (get __class__.__dict__ "getInstance_j3_2") (__get__ self __class__)) #* args)))
    (when (= (len args) 3)
      (return ((. (get __class__.__dict__ "getInstance_j3_3") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "getInstance_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (getInstance #* args)))))

; from java.util.HashMap import HashMap
; from org.allbinary.logic.io.path.AbPath import AbPath
; from org.w3c.dom.Node import Node

