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
; package org.allbinary.logic.java.proxy
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.reflect.InvocationHandler [InvocationHandler])
(defclass InterfaceCastProxy [InvocationHandler]
  (defn _init_fields [self]
    (when (not-in "anyType" (vars self))
      (setv self.anyType None))
    None)
  (defn __init__ [self #^ object anyType]
    (__class__._init_fields self)
    (setv self.anyType anyType)
    None)
  (defn [staticmethod] newInstance [#^ object anyType]
    (import java.lang.reflect.Proxy [Proxy])
    (return (Proxy.newProxyInstance (. (__import__ "java.lang.ClassLoader" :fromlist ["ClassLoader"]) ClassLoader (getSystemClassLoader)) (. (type anyType) (getInterfaces)) (InterfaceCastProxy anyType))))
  (defn invoke [self #^ object proxyObject #^ Method proxyMethod #^ (get list object) proxyArgs]
    (setv methodName (proxyMethod.getName))
    (setv realMethod (. (type self.anyType) (getMethod methodName (proxyMethod.getParameterTypes))))
    (when (not (java_predicate realMethod "isAccessible"))
      (realMethod.setAccessible True))
    (return (proxyMethod.invoke self.anyType proxyArgs))))

; from java.lang.reflect.Method import Method
; from java.lang.reflect.Proxy import Proxy

