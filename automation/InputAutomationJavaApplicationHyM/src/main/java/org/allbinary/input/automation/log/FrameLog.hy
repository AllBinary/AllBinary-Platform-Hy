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
; package org.allbinary.input.automation.log
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [lazy_static])
(defclass FrameLog []
  (setv #^ (get list int) frameBytes None)
  (setv #^ (get list int) info None)
  (setv #^ (get list int) actions None)
  (defn _init_fields [self]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (when (not-in "frame" (vars self))
      (setv self.frame None))
    (setv self.infoStringBuffer (StringMaker))
    (setv self.actionsStringBuffer (StringMaker))
    None)
  (defn __init__ [self frame]
    (__class__._init_fields self)
    (setv self.frame frame)
    None)
  (defn addInfo [self infoString]
    (self.infoStringBuffer.append infoString)
    None)
  (defn addActions [self vectorOfStrings]
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv size (vectorOfStrings.size))
    (for [index (range 0 size)]
      (self.addAction (vectorOfStrings.get index)))
    None)
  (defn addAction [self action]
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (self.actionsStringBuffer.append action)
    (self.actionsStringBuffer.append (. (CommonSeps.getInstance) NEW_LINE))
    None)
  (defn write [self]
    (import java.io.File [File])
    (import java.io.FileOutputStream [FileOutputStream])
    (import org.allbinary.input.automation.ImageOutputData [ImageOutputData])
    (import org.allbinary.logic.java.number.LongUtil [LongUtil])
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (setv filePathStringBuffer (StringMaker))
    (filePathStringBuffer.append ImageOutputData.SAVE_PATH)
    (filePathStringBuffer.append (LongUtil.fillIn (str self.frame)))
    (filePathStringBuffer.append ".txt")
    (setv filePath (str filePathStringBuffer))
    (setv fileOutputStream (FileOutputStream (File filePath)))
    (fileOutputStream.write FrameLog.frameBytes)
    (fileOutputStream.write (list (. (str (self.getFrame)) (encode))))
    (fileOutputStream.write "\n")
    (fileOutputStream.write FrameLog.info)
    (fileOutputStream.write (list (. (str self.infoStringBuffer) (encode))))
    (fileOutputStream.write "\n")
    (fileOutputStream.write FrameLog.actions)
    (fileOutputStream.write (list (. (str self.actionsStringBuffer) (encode))))
    (fileOutputStream.close)
    None)
  (defn getFrame [self]
    (return self.frame)))

; from java.io.File import File
; from java.io.FileOutputStream import FileOutputStream
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.allbinary.input.automation.ImageOutputData import ImageOutputData
; from org.allbinary.logic.java.number.LongUtil import LongUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.string.CommonSeps import CommonSeps
(defn _FrameLog_frameBytes []
  (return (list (. (str "Frame: ") (encode)))))

(lazy_static FrameLog "frameBytes" _FrameLog_frameBytes)
(defn _FrameLog_info []
  (return (list (. (str "Info: \n") (encode)))))

(lazy_static FrameLog "info" _FrameLog_info)
(defn _FrameLog_actions []
  (return (list (. (str "Actions: \n") (encode)))))

(lazy_static FrameLog "actions" _FrameLog_actions)

