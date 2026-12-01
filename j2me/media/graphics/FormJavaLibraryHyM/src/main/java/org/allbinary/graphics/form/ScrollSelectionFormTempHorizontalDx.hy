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
; package org.allbinary.graphics.form
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import org.allbinary.graphics.form.ItemIndexDx [ItemIndexDx])
(defclass [java_inherited_overloads] ScrollSelectionFormTempHorizontalDx [ItemIndexDx]
  (defn _java_defaults [self]
    (. (vars self) (setdefault "scrollSelectionForm" None))
    None)
  (defn _init_fields [self]
    (when (not-in "scrollSelectionForm" (vars self))
      (setv self.scrollSelectionForm None))
    None)
  (defn __init__ [self scrollSelectionForm]
    (__class__._java_defaults self)
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.scrollSelectionForm scrollSelectionForm)
    None)
  (defn getDx [self index item dx dy]
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (return (self.scrollSelectionForm.getSelectedIndexForPointTempHorizontalDx index item dx dy))))

; from org.allbinary.graphics.form.item.ABCustomItem import ABCustomItem

