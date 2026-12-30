; 
; AllBinary Open License Version 1 
; Copyright (c) 2025 AllBinary 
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
; package org.allbinary.game.configuration.persistance
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass PersistanceStrings []
  (setv #^ PersistanceStrings instance None)
  (defn _init_fields [self]
    (setv self.SAVING "Saving: ")
    (setv self.NUMBER_OF_RECORDS "Number of records: ")
    (setv self.LOADING_ID "Loading data with id: ")
    (setv self.LOAD_ALL "loadAll")
    (setv self.DELETING_WITH_ID "Deleting data with id: ")
    (setv self.CLOSING_RECORDSTORE "Closing RecordStore")
    (setv self.NOT_SAVING "Not Saving: ")
    (setv self.ERROR_LOADING "Error Loading gameActionInput: ")
    (setv self.ERROR_LOADING_ID "Error Loading id: ")
    (setv self.ID " id: ")
    (setv self.GAME_ACTION_INPUT " GameActionInput: ")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return PersistanceStrings.instance)))

(defn _PersistanceStrings_instance []
  (return (PersistanceStrings)))

(lazy_static PersistanceStrings "instance" _PersistanceStrings_instance)

