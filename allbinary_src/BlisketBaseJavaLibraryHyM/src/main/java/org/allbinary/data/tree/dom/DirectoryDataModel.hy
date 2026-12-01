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
; package org.allbinary.data.tree.dom
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.logic.visual.transform.TransformInterface [TransformInterface])
(import org.allbinary.data.tree.dom.DomNodeInterface [DomNodeInterface])
(defclass DirectoryDataModel [#* (java_bases DomNodeInterface TransformInterface)]
  (defn _init_fields [self]
    (when (not-in "fileBasicArrayList" (vars self))
      (setv self.fileBasicArrayList None))
    (when (not-in "transformDocumentInterface" (vars self))
      (setv self.transformDocumentInterface None))
    (setv self.NO_TYPE 0)
    None)
  (defn __init__ [self file]
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.allbinary.logic.io.file.directory.Directory [Directory])
    (import org.allbinary.logic.visual.transform.data.TransformDocumentFactory [TransformDocumentFactory])
    (import org.allbinary.logic.visual.transform.data.TransformDocumentInterface [TransformDocumentInterface])
    (__class__._init_fields self)
    (setv self.fileBasicArrayList (. (Directory.getInstance) (search file)))
    (setv self.transformDocumentInterface (TransformDocumentFactory.getInstance))
    None)
  (defn getTypeId [self]
    (return self.NO_TYPE))
  (defn getTransformInfoInterface [self]
    (import org.allbinary.logic.visual.transform.info.TransformInfoInterface [TransformInfoInterface])
    (return None))
  (defn setTransformDocumentInterface [self transformDocumentInterface]
    (import org.allbinary.logic.visual.transform.data.TransformDocumentInterface [TransformDocumentInterface])
    (setv self.transformDocumentInterface transformDocumentInterface)
    None)
  (defn getTransformDocumentInterface [self]
    (import org.allbinary.logic.visual.transform.data.TransformDocumentInterface [TransformDocumentInterface])
    (return self.transformDocumentInterface))
  (defn toXmlNode [self document]
    (import org.allbinary.data.tree.dom.FileDomDataModel [FileDomDataModel])
    (import org.allbinary.logic.io.file.AbFile [AbFile])
    (import org.w3c.dom.Document [Document])
    (import org.w3c.dom.Node [Node])
    (setv dirNode (document.createElement "dir"))
    (setv size (self.fileBasicArrayList.size))
    (setv nextFile None)
    (setv fileNode None)
    (for [index (range 0 size)]
      (setv nextFile (self.fileBasicArrayList.get index))
      (setv fileNode (. (FileDomDataModel nextFile) (toXmlNode document)))
      (dirNode.appendChild fileNode))
    (return dirNode))
  (defn toXmlDoc [self]
    (import org.w3c.dom.Document [Document])
    (return (. (self.getTransformDocumentInterface) (getDoc))))
  (defn view [self]
    (import org.allbinary.data.tree.dom.document.XmlDocumentHelper [XmlDocumentHelper])
    (import org.w3c.dom.Node [Node])
    (setv node (self.toXmlNode (. (self.getTransformDocumentInterface) (getDoc))))
    (. (self.getTransformDocumentInterface) (getBaseNode) (appendChild node))
    (return (XmlDocumentHelper.toString (. (self.getTransformDocumentInterface) (getDoc))))))

; from org.allbinary.data.tree.dom.document.XmlDocumentHelper import XmlDocumentHelper
; from org.allbinary.logic.io.file.AbFile import AbFile
; from org.allbinary.logic.io.file.directory.Directory import Directory
; from org.allbinary.logic.visual.transform.data.TransformDocumentFactory import TransformDocumentFactory
; from org.allbinary.logic.visual.transform.data.TransformDocumentInterface import TransformDocumentInterface
; from org.allbinary.logic.visual.transform.info.TransformInfoInterface import TransformInfoInterface
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.w3c.dom.Document import Document
; from org.w3c.dom.Node import Node

