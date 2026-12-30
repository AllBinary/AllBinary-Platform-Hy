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
; package org.allbinary.logic.io
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass BufferedWriterUtil []
  (setv #^ BufferedWriterUtil instance None)
  (defn _init_fields [self]
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (import org.allbinary.string.CommonLabels [CommonLabels])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.commonStrings (CommonStrings.getInstance))
    (setv self.commonLabels (CommonLabels.getInstance))
    (setv self.REMOVING_OLD "Remove old for overwriting: ")
    None)
  (defn __init__ [self]
    (__class__._init_fields self)
    None)
  (defn [staticmethod] getInstance []
    (return BufferedWriterUtil.instance))
  (defn overwrite_j2_1 [self #^ str path #^ str data]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv abFile (AbFile.createAbFile path))
    (if (abFile.exists)
      (do
        (self.logUtil.putF (+ (if (is-not self.REMOVING_OLD None) self.REMOVING_OLD "null") (if (is-not path None) path "null")) self self.commonStrings.CREATE)
        (abFile.delete))
      (do
        (setv name (. (AbPathData.getInstance) (removeNameFromPath path)))
        (setv abFileDirectory (AbFile.createAbFile name))
        (if (abFileDirectory.exists)
          None
          (do
            (setv stringBuilder (StringMaker))
            (self.logUtil.putF (str (. (stringBuilder.append self.commonStrings.CREATE) (append self.commonLabels.COLON_SEP) (append name))) self self.commonStrings.CREATE)
            (setv result (abFileDirectory.mkdirs))
            (stringBuilder.delete 0 (stringBuilder.length))
            (self.logUtil.putF (str (. (stringBuilder.append self.commonLabels.RESULT_) (appendboolean result))) self self.commonStrings.CREATE)))))
    (self.write abFile data)
    None)
  (defn overwrite_j2_2 [self #^ AbFile abFile #^ str data]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.path.AbPathData [AbPathData])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (if (abFile.exists)
      (do
        (self.logUtil.putF (+ (if (is-not self.REMOVING_OLD None) self.REMOVING_OLD "null") (if (is-not (setx _js (abFile.getPath)) None) _js "null")) self self.commonStrings.CREATE)
        (abFile.delete))
      (do
        (setv name (. (AbPathData.getInstance) (removeNameFromPath (abFile.getAbsolutePath))))
        (setv abFileDirectory (AbFile.createAbFile name))
        (if (abFileDirectory.exists)
          None
          (do
            (setv stringBuilder (StringMaker))
            (self.logUtil.putF (str (. (stringBuilder.append self.commonStrings.CREATE) (append self.commonLabels.COLON_SEP) (append name))) self self.commonStrings.CREATE)
            (setv result (abFileDirectory.mkdirs))
            (stringBuilder.delete 0 (stringBuilder.length))
            (self.logUtil.putF (str (. (stringBuilder.append self.commonLabels.RESULT_) (appendboolean result))) self self.commonStrings.CREATE)))))
    (self.write abFile data)
    None)
  (defn overwrite [self #* args]
    (when (and (= (len args) 2) True (or (is (get args 0) None) (isinstance (get args 0) str)) (or (is (get args 1) None) (isinstance (get args 1) str)))
      (return ((. (get __class__.__dict__ "overwrite_j2_1") (__get__ self __class__)) #* args)))
    (when (= (len args) 2)
      (return ((. (get __class__.__dict__ "overwrite_j2_2") (__get__ self __class__)) #* args)))
    (setv implementation (__class__.__dict__.get (+ "overwrite_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (overwrite #* args))))
  (defn write [self #^ AbFile abFile #^ str data]
    (import java.io.FileWriter [FileWriter])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.AbFileNativeUtil [AbFileNativeUtil])
    (setv fileOut (BufferedWriter (FileWriter (AbFileNativeUtil.get abFile))))
    (fileOut.write data 0 (len data))
    (fileOut.newLine)
    (fileOut.flush)
    None))

; from java.io.BufferedWriter import BufferedWriter
; from java.io.FileWriter import FileWriter
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.file.AbFileNativeUtil import AbFileNativeUtil
; from org.allbinary.logic.io.path.AbPathData import AbPathData
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonLabels import CommonLabels
; from org.allbinary.string.CommonStrings import CommonStrings
(defn _BufferedWriterUtil_instance []
  (return (BufferedWriterUtil)))

(lazy_static BufferedWriterUtil "instance" _BufferedWriterUtil_instance)
; java.lang classes the module uses (Cython resolves module names when it compiles)
(import java.io.BufferedWriter [BufferedWriter])

