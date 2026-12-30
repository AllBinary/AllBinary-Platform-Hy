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
; package org.allbinary.media.graphics.geography.map.racetrack
(import __future__ [annotations])
(import java.lang.System [System])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(defclass RaceTracksPathPrinter []
  (defn printPath [self #^ BasicArrayList list_]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.logic.communication.log.PreLogUtil [PreLogUtil])
    (setv size (list_.size))
    (for [index (range 0 size)]
      (setv anyType (list_.get index))
      (PreLogUtil.put (str (. (StringMaker) (append "pathList.add(cellPositionFactory.getInstance") (append (str anyType)) (append ");"))) self "printPath"))
    None)
  (defn printPaths [self #^ BasicArrayList list_]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (setv size (list_.size))
    (for [index (range 0 size)]
      (print (if (is-not (setx _js (str (. (StringMaker) (append " Path ") (appendint index) (append (. (CommonLabels.getInstance) COLON_SEP))))) None) _js "null"))
      (self.printPath (list_.get index)))
    None))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.logic.communication.log.PreLogUtil import PreLogUtil
; from org.allbinary.string.CommonLabels import CommonLabels

