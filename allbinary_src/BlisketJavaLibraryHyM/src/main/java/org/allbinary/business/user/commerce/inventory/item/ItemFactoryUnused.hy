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
; package org.allbinary.business.user.commerce.inventory.item
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(defclass ItemFactoryUnused []
  (defn __init__ [self]
    None)
  (defn [staticmethod] getInstance_j1_1 [#^ HashMap hashMap]
    (import org.allbinary.business.user.commerce.inventory.item.Item [Item])
    (import java.util.HashMap [HashMap])
    (import org.allbinary.business.user.commerce.money.MoneyException [MoneyException])
    (import org.allbinary.data.tables.TableMappingInterface [TableMappingInterface])
    (return (Item hashMap)))
  (defn [staticmethod] getInstance_j1_2 [#^ HttpServletRequest request]
    (import org.allbinary.business.user.commerce.inventory.item.Item [Item])
    (import org.allbinary.business.user.commerce.money.MoneyException [MoneyException])
    (import org.allbinary.data.tables.TableMappingInterface [TableMappingInterface])
    (import org.allbinary.logic.communication.http.request.RequestParams [RequestParams])
    (return (Item (. (RequestParams request) (toHashMap)))))
  (defn [staticmethod] getInstance [#* args]
    (when (and (= (len args) 1) True (or (is (get args 0) None) (any (gfor base (. (type (get args 0)) __mro__) (= base.__name__ "HashMap")))))
      (return (ItemFactoryUnused.getInstance_j1_1 #* args)))
    (when (= (len args) 1)
      (return (ItemFactoryUnused.getInstance_j1_2 #* args)))
    (return ((getattr ItemFactoryUnused (+ "getInstance_j" (str (len args)))) #* args))))

; from java.util.HashMap import HashMap
; from javax.servlet.http.HttpServletRequest import HttpServletRequest
; from org.allbinary.business.user.commerce.money.MoneyException import MoneyException
; from org.allbinary.data.tables.TableMappingInterface import TableMappingInterface
; from org.allbinary.logic.communication.http.request.RequestParams import RequestParams

