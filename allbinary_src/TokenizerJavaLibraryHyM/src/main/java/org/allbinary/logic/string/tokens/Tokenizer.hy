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
; package org.allbinary.logic.string.tokens
(import __future__ [annotations])
(defclass Tokenizer []
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (when (not-in "sep" (vars self))
      (setv self.sep None))
    (setv self.endSep (. (StringUtil.getInstance) EMPTY_STRING))
    None)
  (defn __init__ [self sep]
    (import org.allbinary.TsUtil [TsUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (__class__._init_fields self)
    (when (= (. (TsUtil.getInstance) (compareTo sep (. (StringUtil.getInstance) EMPTY_STRING))) 0)
      (raise (Exception "Sep provided is not valid")))
    (setv self.sep sep)
    None)
  (defn setSep [self sep]
    (setv self.sep sep)
    None)
  (defn setEndSep [self endSep]
    (setv self.endSep endSep)
    None)
  (defn getInsideSep [self string]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv tokenList (BasicArrayListD))
    (setv index 0)
    (setv size (len string))
    (while (< index size)
      (setv index (string.find self.sep index))
      (if (!= index (- 1))
        (do
          (setv end (string.find self.endSep (+ index (len self.sep))))
          (if (!= end (- 1))
            (do
              (tokenList.add (cut string (+ index (len self.sep)) (- end (- (len self.endSep) 1)) None))
              (setv index (+ end (len self.endSep))))
            None))
        (break)))
    (return tokenList))
  (defn getTokensFromString [self string tokenVector]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv index 0)
    (setv end 0)
    (while (< index (len string))
      (setv end (string.find self.sep index))
      (if (!= end (- 1))
        (do
          (tokenVector.add (cut string index end None))
          (setv index (+ end (len self.sep))))
        (do
          (tokenVector.add (cut string index (len string) None))
          (break))))
    (return tokenVector))
  (defn getTokens [self stringVector]
    (import org.allbinary.logic.StdUtil [StdUtil])
    (import org.allbinary.logic.string.StringUtil [StringUtil])
    (import org.allbinary.util.ABHashtable [ABHashtable])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv tokenHashtable (. (StdUtil.getInstance) (createHashtable)))
    (setv string (. (StringUtil.getInstance) EMPTY_STRING))
    (setv end 0)
    (setv size (stringVector.size))
    (for [index (range 0 size)]
      (setv string (get stringVector.objectArray index))
      (setv end (string.find self.sep))
      (when (>= end 0)
        (tokenHashtable.put (cut string 0 end None) (cut string (+ end 1) (len string) None))))
    (return tokenHashtable)))

; from org.allbinary.TsUtil import TsUtil
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.string.StringUtil import StringUtil
; from org.allbinary.util.ABHashtable import ABHashtable
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

