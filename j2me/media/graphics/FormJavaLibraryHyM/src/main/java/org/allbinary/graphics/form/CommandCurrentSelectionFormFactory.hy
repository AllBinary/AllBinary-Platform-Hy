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
(defclass CommandCurrentSelectionFormFactory []
  (defn [staticmethod] getInstance [title items rectangle formType border moveForSmallScreen backgroundBasicColor foregroundBasicColor]
    (import org.allbinary.graphics.form.ScrollSelectionFormNoneFactory [ScrollSelectionFormNoneFactory])
    (import org.allbinary.graphics.form.CommandCurrentSelectionForm [CommandCurrentSelectionForm])
    (import org.allbinary.game.configuration.feature.Features [Features])
    (import org.allbinary.game.configuration.feature.TouchFeatureFactory [TouchFeatureFactory])
    (import org.allbinary.graphics.Rectangle [Rectangle])
    (import org.allbinary.graphics.color.BasicColor [BasicColor])
    (import org.allbinary.graphics.form.item.ABCustomItem [ABCustomItem])
    (if (. (Features.getInstance) (isFeature (. (TouchFeatureFactory.getInstance) TOUCH_ENABLED)))
      (do
        (setv scrollSelectionForm (CommandCurrentSelectionForm title items border moveForSmallScreen backgroundBasicColor foregroundBasicColor))
        (scrollSelectionForm.init rectangle formType)
        (return scrollSelectionForm))
      (return (ScrollSelectionFormNoneFactory.getInstance)))
    None))

; from org.allbinary.game.configuration.feature.Features import Features
; from org.allbinary.game.configuration.feature.TouchFeatureFactory import TouchFeatureFactory
; from org.allbinary.graphics.Rectangle import Rectangle
; from org.allbinary.graphics.color.BasicColor import BasicColor
; from org.allbinary.graphics.form.item.ABCustomItem import ABCustomItem

