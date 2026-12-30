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
; package org.allbinary.game.score
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import org.allbinary.game.score.HighScoresInterface [HighScoresInterface])
(defclass HighScores [HighScoresInterface]
  (defn _init_fields [self]
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv self.orderedHighScoresList (BasicArrayListD))
    (when (not-in "name" (vars self))
      (setv self.name None))
    (when (not-in "heading" (vars self))
      (setv self.heading None))
    (setv self.columnOneHeading "Name")
    (when (not-in "columnTwoHeading" (vars self))
      (setv self.columnTwoHeading None))
    None)
  (defn __init__ [self #^ str name #^ str heading #^ str columnTwoHeading]
    (__class__._init_fields self)
    (setv self.name name)
    (setv self.heading heading)
    (setv self.columnTwoHeading columnTwoHeading)
    None)
  (defn setList [self #^ BasicArrayList orderedHighScoresList]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv self.orderedHighScoresList orderedHighScoresList)
    None)
  (defn getList [self]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (return self.orderedHighScoresList))
  (defn getName [self]
    (return self.name))
  (defn getTotal [self]
    (return (. (self.getList) (size))))
  (defn addHighScore [self #^ HighScore newHighScore]
    (self.orderedHighScoresList.add newHighScore)
    None)
  (defn getHeading [self]
    (return self.heading))
  (defn getColumnOneHeading [self]
    (return self.columnOneHeading))
  (defn getColumnTwoHeading [self]
    (return self.columnTwoHeading))
  (defn isBestScore [self #^ HighScore newHighScore]
    (return False))
  (defn toString [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append "HighScores: ")
    (stringBuffer.append self.heading)
    (stringBuffer.append (. (CommonSeps.getInstance) SPACE))
    (stringBuffer.append (. (CommonLabels.getInstance) TOTAL_LABEL))
    (stringBuffer.appendint (self.orderedHighScoresList.size))
    (return (str stringBuffer)))
  (defn __str__ [self]
    (return (self.toString))))

; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD

