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
; package org.allbinary.graphics.j2me.workarea.canvas
(import __future__ [annotations])
(import java.lang.JavaRuntimeStatic [java_super_call])
(import java.lang.JavaRuntimeStatic [java_inherited_overloads])
(import java.lang.JavaRuntimeStatic [java_predicate])
(import java.lang.JavaRuntimeStatic [java_divide])
(import java.lang.JavaRuntimeStatic [java_str java_float_str java_double_str java_idiv java_ldiv java_irem java_fdiv java_frem java_d2i java_d2l java_string_hash java_compare_to java_box_same java_box_hash java_unbox java_round])
(import java.lang.JavaRuntimeStatic [java_substring java_last_index_of java_split java_get_bytes java_new_string java_int_to_string])
(import java.lang.JavaRuntimeStatic [lazy_static])
(import java.lang.JavaRuntimeStatic [java_bases])
(import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventListener [MyGraphicItemEventListener])
; from java.awt.event.KeyListener import KeyListener
; from java.awt.event.MouseListener import MouseListener
; from java.awt.event.MouseMotionListener import MouseMotionListener
; from javax.swing.JPanel import JPanel
(defclass [java_inherited_overloads] CanvasJPanel [#* (java_bases JPanel MouseListener MouseMotionListener KeyListener MyGraphicItemEventListener)]
  (setv #^ int frame 0)
  (setv #^ Color gridColor None)
  (setv #^ Color backgroundColor None)
  (defn _java_defaults [self]
    (. (vars self) (setdefault "logUtil" None))
    (. (vars self) (setdefault "guiLog" None))
    (. (vars self) (setdefault "gameInputStrings" None))
    (. (vars self) (setdefault "selectedTool" None))
    (. (vars self) (setdefault "graphicItemHashMap" None))
    (. (vars self) (setdefault "canvasDimension" None))
    (. (vars self) (setdefault "angle" 0.0))
    (. (vars self) (setdefault "canvasTreeNode" None))
    (. (vars self) (setdefault "frameLabel" None))
    (. (vars self) (setdefault "workAreaJTreeJPanel" None))
    (. (vars self) (setdefault "grid" None))
    None)
  (defn _init_fields [self]
    (import org.allbinary.game.input.GameInputStrings [GameInputStrings])
    (import org.allbinary.logic.communication.log.GuiLog [GuiLog])
    (import org.allbinary.logic.communication.log.LogUtil [LogUtil])
    (setv self.logUtil (LogUtil.getInstance))
    (setv self.guiLog (GuiLog.getInstance))
    (setv self.gameInputStrings (GameInputStrings.getInstance))
    (setv self.selectedTool None)
    (when (not-in "graphicItemHashMap" (vars self))
      (setv self.graphicItemHashMap None))
    (when (not-in "canvasDimension" (vars self))
      (setv self.canvasDimension None))
    (setv self.angle 0.0)
    (when (not-in "canvasTreeNode" (vars self))
      (setv self.canvasTreeNode None))
    (when (not-in "frameLabel" (vars self))
      (setv self.frameLabel None))
    (when (not-in "workAreaJTreeJPanel" (vars self))
      (setv self.workAreaJTreeJPanel None))
    (when (not-in "grid" (vars self))
      (setv self.grid None))
    None)
  (defn __init__ [self #* args]
    (cond
      (= (len args) 4)
        (__class__._constructor4 self #* args)
      (= (len args) 3)
        (__class__._constructor3 self #* args))
    None)
  (defn _constructor4 [self #^ WorkAreaJTreeJPanel workAreaJTreeJPanel #^ Dimension dimension #^ int x #^ int y]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.j2me.workarea.canvas.Grid [Grid])
    (import org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel [WorkAreaJTreeJPanel])
    (import org.allbinary.log.LOGGING [LOGGING])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.grid (Grid))
    (try
      (setv self.workAreaJTreeJPanel workAreaJTreeJPanel)
      (self.initComponents)
      (self.initMyComponents)
      (self.setSize dimension)
      (self.setCanvasSize x y)
      (except [e Exception]
        (when (LOGGING.contains LOGGING.GRAPHICSCREATION)
          ((if (= (. (type self.guiLog) __name__) "GuiLog") (getattr self.guiLog "put_j4_1" self.guiLog.put) self.guiLog.put) "Constructor Error" self "contructor" e))))
    None)
  (defn _constructor3 [self #^ WorkAreaJTreeJPanel workAreaJTreeJPanel #^ Dimension dimension #^ CanvasDom canvasDom]
    (__class__._java_defaults self)
    (import org.allbinary.graphics.j2me.workarea.canvas.Grid [Grid])
    (import org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel [WorkAreaJTreeJPanel])
    (import org.allbinary.log.LOGGING [LOGGING])
    (. (super) (__init__))
    (__class__._init_fields self)
    (setv self.grid (Grid (canvasDom.getGrid)))
    (try
      (setv self.workAreaJTreeJPanel workAreaJTreeJPanel)
      (self.initComponents)
      (self.initMyComponents)
      (self.setSize dimension)
      (self.setCanvasSize (. (canvasDom.getDimension) (getWidth)) (. (canvasDom.getDimension) (getHeight)))
      (setv self.graphicItemHashMap (canvasDom.getGraphicItemHashMap))
      (setv graphicItemArray (. (self.graphicItemHashMap.keySet) (toArray)))
      (setv size (len graphicItemArray))
      (for [index (range 0 size)]
        (setv graphicItemTreeNode (get graphicItemArray index))
        (self.canvasTreeNode.add graphicItemTreeNode))
      (self.repaint)
      (self.setAngle (canvasDom.getAngle))
      (self.workAreaJTreeJPanel.updateTree)
      (self.workAreaJTreeJPanel.expand)
      (self.workAreaJTreeJPanel.repaint)
      (except [e Exception]
        (when (LOGGING.contains LOGGING.GRAPHICSCREATION)
          ((if (= (. (type self.guiLog) __name__) "GuiLog") (getattr self.guiLog "put_j4_1" self.guiLog.put) self.guiLog.put) "Constructor Error" self "contructor" e))))
    None)
  (defn initMyComponents [self]
    (import org.allbinary.graphics.j2me.workarea.canvas.CanvasTreeLabel [CanvasTreeLabel])
    (import org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension [IntegerDimension])
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventService [MyGraphicItemEventService])
    (import org.allbinary.logic.StdUtil [StdUtil])
    (setv self.frameLabel (CanvasTreeLabel (+ "FrameLabel" (if (is-not (setx _js (str (int CanvasJPanel.frame))) None) _js "null"))))
    (setv self.canvasTreeNode (DefaultMutableTreeNode self.frameLabel))
    (setv CanvasJPanel.frame (if (!= CanvasJPanel.frame 2147483647) (+ CanvasJPanel.frame 1) (- 2147483648)))
    (self.workAreaJTreeJPanel.add (self.getTreeNode))
    (setv self.graphicItemHashMap (. (StdUtil.getInstance) (createHashMap)))
    (setattr self.grid "grid" (. (PointFactory.getInstance) (createXY 0 0)))
    (self.setCanvasDimension (IntegerDimension 0 0))
    (setv self.selectedTool None)
    (self.addKeyListener self)
    (self.addMouseListener self)
    (self.addMouseMotionListener self)
    (MyGraphicItemEventService.addListener self)
    None)
  (defn getTreeNode [self]
    (return self.canvasTreeNode))
  (defn initComponents [self]
    (self.setLayout (GridLayout 1 1))
    None)
  (defn setCanvasSize [self #^ int x #^ int y]
    (import org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension [IntegerDimension])
    (import org.allbinary.graphics.j2me.GraphicsException [GraphicsException])
    (setv self.grid.isGridPossible_field True)
    (when (<= x 0)
      (setv self.grid.isGridPossible_field False)
      (raise (GraphicsException (+ "X Size Error: " (str x)) self "setWorkAreaSize")))
    (when (<= y 0)
      (setv self.grid.isGridPossible_field False)
      (raise (GraphicsException (+ "Y Size Error: " (str y)) self "setWorkAreaSize")))
    (when (> x (self.getWidth))
      (setv self.grid.isGridPossible_field False))
    (when (> y (self.getHeight))
      (setv self.grid.isGridPossible_field False))
    (self.setCanvasDimension (IntegerDimension x y))
    (setv self.grid.isChanged True)
    None)
  (defn setGrid_j1 [self #^ GPoint point]
    (import org.allbinary.graphics.GPoint [GPoint])
    (self.setGrid (point.getX) (point.getY))
    None)
  (defn setGrid_j2 [self #^ int xSize #^ int ySize]
    (import org.allbinary.graphics.PointFactory [PointFactory])
    (import org.allbinary.graphics.j2me.GraphicsException [GraphicsException])
    (try
      (when (or (>= xSize (java_divide (. (self.getCanvasDimension) (getWidth)) 2)) (< xSize 1))
        (raise (GraphicsException (+ "X Size Error: " (str xSize) " WorkArea X: " (java_str (. (self.getCanvasDimension) (getWidth)))) self "setGrid")))
      (when (or (>= ySize (java_divide (. (self.getCanvasDimension) (getHeight)) 2)) (< ySize 1))
        (raise (GraphicsException (+ "Y Size Error" (str ySize) " WorkArea Y: " (java_str (. (self.getCanvasDimension) (getHeight)))) self "setGrid")))
      (setattr self.grid "grid" (. (PointFactory.getInstance) (createXY xSize ySize)))
      (setv self.grid.isChanged True)
      (except [e Exception]
        None))
    None)
  (defn setGrid [self #* args]
    (setv implementation (__class__.__dict__.get (+ "setGrid_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (setGrid #* args))))
  (defn setDefaultGrid [self]
    (setv xPixelsPerWorkAreaPixel (java_divide (self.getWidth) (. (self.getCanvasDimension) (getWidth))))
    (setv yPixelsPerWorkAreaPixel (java_divide (self.getHeight) (. (self.getCanvasDimension) (getHeight))))
    (self.setGrid 1 1)
    (setv self.grid.isChanged True)
    None)
  (defn getAngle [self]
    (return self.angle))
  (defn setAngle [self #^ float angle]
    (setv self.angle angle)
    None)
  (defn addAngle [self #^ float angle]
    (self.setAngle (+ self.angle angle))
    None)
  (defn explodeAll [self]
    (import org.allbinary.graphics.GPoint [GPoint])
    (import org.allbinary.graphics.j2me.workarea.tools.GraphicItemFactory [GraphicItemFactory])
    (import org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface [GraphicItemInterface])
    (import org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem [LinesGraphicItem])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (import org.allbinary.util.BasicArrayListD [BasicArrayListD])
    (setv newPoints (BasicArrayListD))
    (setv graphicItemArray (. (self.getGraphicItemHashMap) (keySet) (toArray)))
    (setv size (len graphicItemArray))
    (for [index (range 0 size)]
      (setv graphicItemNode (get graphicItemArray index))
      (setv graphicItem (. (self.getGraphicItemHashMap) (get graphicItemNode)))
      (when (= (graphicItem.getName) (LinesGraphicItem.getStaticName))
        (while (> (. (graphicItem.getPointsInterface) (getSize)) 2)
          (setv newGraphicItem (. (GraphicItemFactory.getInstance) (getInstance (graphicItem.getName)) (getInstance self)))
          (setv pointOne (GPoint.getInstance (graphicItem.removePoint)))
          (setv pointTwo (GPoint.getInstance (graphicItem.removePoint)))
          (when (and (is-not pointOne None) (is-not pointTwo None))
            (newGraphicItem.addPoint pointOne)
            (newGraphicItem.addPoint pointTwo))
          (newPoints.add newGraphicItem))))
    (setv size2 (newPoints.size))
    (for [index (range 0 size2)]
      (setv newGraphicItem (newPoints.get index))
      (self.canvasTreeNode.add (newGraphicItem.getTreeNode))
      (. (self.getGraphicItemHashMap) (put (newGraphicItem.getTreeNode) newGraphicItem)))
    (self.workAreaJTreeJPanel.updateTree)
    (self.workAreaJTreeJPanel.expand)
    (self.workAreaJTreeJPanel.repaint)
    None)
  (defn explode [self #^ int howMuch #^ int explosionType]
    (import org.allbinary.animation.VectorExplosionGenerator [VectorExplosionGenerator])
    (import org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface [GraphicItemInterface])
    (import org.allbinary.graphics.j2me.workarea.tools.Points [Points])
    (import org.allbinary.graphics.pipeline.RandomRotationFactory [RandomRotationFactory])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv graphicItemArray (. (self.getGraphicItemHashMap) (keySet) (toArray)))
    (setv size (len graphicItemArray))
    (for [index (range 0 size)]
      (setv item (. (self.getGraphicItemHashMap) (get (get graphicItemArray index))))
      (setv basicArrayList (. (VectorExplosionGenerator.getInstance) (createList (. (item.getPointsInterface) (getPoints)) howMuch (. (VectorExplosionGenerator.getInstance) RANDOM))))
      (setv newPoints (Points))
      (newPoints.addPoints basicArrayList)
      (item.setPointsInterface newPoints)
      (setv angleDelta (. (RandomRotationFactory.getInstance) (getNextRandomAngle howMuch)))
      (item.setAngle (float angleDelta)))
    (self.repaint)
    None)
  (defn mirror [self]
    (import org.allbinary.animation.VectorMirrorGenerator [VectorMirrorGenerator])
    (import org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface [GraphicItemInterface])
    (import org.allbinary.graphics.j2me.workarea.tools.Points [Points])
    (import org.allbinary.util.BasicArrayList [BasicArrayList])
    (setv width (. (self.getCanvasDimension) (getWidth)))
    (setv graphicItemArray (. (self.getGraphicItemHashMap) (keySet) (toArray)))
    (setv size (len graphicItemArray))
    (for [index (range 0 size)]
      (setv item (. (self.getGraphicItemHashMap) (get (get graphicItemArray index))))
      (setv basicArrayList (. (VectorMirrorGenerator.getInstance) (getInstance (. (item.getPointsInterface) (getPoints)) width)))
      (setv newPoints (Points))
      (newPoints.addPoints basicArrayList)
      (item.setPointsInterface newPoints))
    (self.repaint)
    None)
  (defn center [self]
    (import org.allbinary.animation.vector.VectorCenterGenerator [VectorCenterGenerator])
    (. (VectorCenterGenerator) (transform (self.getGraphicItemHashMap)))
    (self.repaint)
    None)
  (defn setNewTool [self]
    (import org.allbinary.graphics.j2me.GraphicsException [GraphicsException])
    (import org.allbinary.graphics.j2me.StatusFactory [StatusFactory])
    (import org.allbinary.graphics.j2me.workarea.tools.ToolFactory [ToolFactory])
    (try
      (. (StatusFactory.getInstance) (setStatus "Tool Selected"))
      (setv self.selectedTool (. (ToolFactory.getInstance) (getSelectedToolFactory) (getInstance self)))
      (setv newNode (self.selectedTool.getTreeNode))
      (. (self.getGraphicItemHashMap) (put newNode self.selectedTool))
      (self.canvasTreeNode.add newNode)
      (when (is (self.getSelectedTool) None)
        (raise (GraphicsException "No Tool Selected" self "setSelectedTool")))
      (except [e Exception]
        None))
    None)
  (defn duplicateGraphicItem [self #^ GraphicItemInterface graphicItem]
    (import org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface [GraphicItemInterface])
    (setv graphicItemClone (graphicItem.duplicate))
    (. (self.getGraphicItemHashMap) (put (graphicItemClone.getTreeNode) graphicItemClone))
    (self.canvasTreeNode.add (graphicItemClone.getTreeNode))
    None)
  (defn duplicateGraphicItemHashMap [self #^ HashMap hashMap]
    (import java.util.HashMap [HashMap])
    (import org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface [GraphicItemInterface])
    (setv mutableTreeNodeArray (. (hashMap.keySet) (toArray)))
    (setv size (len mutableTreeNodeArray))
    (for [index (range 0 size)]
      (setv treeNode (get mutableTreeNodeArray index))
      (setv graphicItem (hashMap.get treeNode))
      (self.duplicateGraphicItem graphicItem))
    None)
  (defn getGraphicItemHashMap [self]
    (import java.util.HashMap [HashMap])
    (return self.graphicItemHashMap))
  (defn getXPixelsPerWorkAreaPixel [self]
    (setv x (java_divide (* (. (self.getGrid) grid (getX)) (- (self.getWidth) 10)) (. (self.getCanvasDimension) (getWidth))))
    (if (= (. (self.getGrid) (getZoom)) 1)
      (return 1)
      (return x))
    None)
  (defn getYPixelsPerWorkAreaPixel [self]
    (setv y (java_divide (* (. (self.getGrid) grid (getY)) (- (self.getHeight) 10)) (. (self.getCanvasDimension) (getHeight))))
    (if (= (. (self.getGrid) (getZoom)) 1)
      (return 1)
      (return y))
    None)
  (defn getSelectedTool [self]
    (import org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface [GraphicItemInterface])
    (return self.selectedTool))
  (defn drawItems [self #^ Graphics graphics]
    (import org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface [GraphicItemInterface])
    (setv angleDouble (float self.angle))
    (setv graphicItemArray (. (self.getGraphicItemHashMap) (keySet) (toArray)))
    (setv size (len graphicItemArray))
    (for [index (range 0 size)]
      (setv item (. (self.getGraphicItemHashMap) (get (get graphicItemArray index))))
      (item.paint graphics angleDouble (self.getCanvasDimension) (self.getXPixelsPerWorkAreaPixel) (self.getYPixelsPerWorkAreaPixel)))
    None)
  (defn drawGrid [self #^ Graphics graphics]
    (setv xAdjust (java_divide (% (self.getWidth) (self.getXPixelsPerWorkAreaPixel)) 2))
    (setv yAdjust (java_divide (% (self.getHeight) (self.getYPixelsPerWorkAreaPixel)) 2))
    (setv xLeft xAdjust)
    (setv yUpper yAdjust)
    (setv xRight (- (self.getWidth) xAdjust))
    (setv yLower (- (self.getHeight) yAdjust))
    (graphics.setColor CanvasJPanel.gridColor)
    (setv value yAdjust)
    (while (<= value (- (self.getHeight) yAdjust))
      (graphics.drawLine xLeft value xRight value)
      (+= value (self.getYPixelsPerWorkAreaPixel)))
    (setv value xAdjust)
    (while (<= value (- (self.getWidth) xAdjust))
      (graphics.drawLine value yUpper value yLower)
      (+= value (self.getYPixelsPerWorkAreaPixel)))
    None)
  (defn paint [self #^ Graphics graphics]
    (try
      (when (. (self.getGrid) isChanged)
        (graphics.setColor CanvasJPanel.backgroundColor)
        (graphics.fillRect 0 0 (self.getWidth) (self.getHeight))
        (when (and (> (. (self.getGrid) (getZoom)) 2) (. (self.getGrid) isGridOn_field) (. (self.getGrid) isGridPossible_field))
          (self.setDefaultGrid)
          (self.drawGrid graphics))
        (self.drawItems graphics)
        (graphics.drawString (str (float (self.getAngle))) (- (self.getWidth) 75) (- (self.getHeight) 15))
        (setv self.grid.isChanged False))
      (except [e Exception]
        None))
    None)
  (defn repaint [self]
    (when (is-not self.grid None)
      (setv self.grid.isChanged True))
    (java_super_call (super) "repaint")
    None)
  (defn toDom [self]
    (import org.allbinary.graphics.j2me.workarea.canvas.CanvasDom [CanvasDom])
    (import org.w3c.dom.Node [Node])
    (return (. (CanvasDom self) (toDom))))
  (defn changed [self]
    (setv self.grid.isChanged True)
    None)
  (defn mouseClicked [self #^ MouseEvent mouseEvent]
    (import org.allbinary.graphics.j2me.StatusFactory [StatusFactory])
    (import org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface [GraphicItemInterface])
    (import org.allbinary.graphics.j2me.workarea.tools.MouseStrings [MouseStrings])
    (. (StatusFactory.getInstance) (setStatusNoLog (+ (if (is-not (setx _js (. (MouseStrings.getInstance) MOUSE_CLICKED_LABEL)) None) _js "null") (if (is-not (setx _js (self.logMouseEvent mouseEvent)) None) _js "null"))))
    (if (and (is-not (self.getSelectedTool) None) (java_predicate (self.getSelectedTool) "isActive"))
      (do
        (setv graphicItem (self.getSelectedTool))
        (graphicItem.mouseClicked mouseEvent (self.getXPixelsPerWorkAreaPixel) (self.getYPixelsPerWorkAreaPixel)))
      (do
        (self.setNewTool)
        (setv graphicItem (self.getSelectedTool))
        (when (is-not graphicItem None)
          (graphicItem.mouseClicked mouseEvent (self.getXPixelsPerWorkAreaPixel) (self.getYPixelsPerWorkAreaPixel)))))
    (setv self.grid.isChanged True)
    (self.repaint)
    (self.workAreaJTreeJPanel.updateTree)
    (self.workAreaJTreeJPanel.expand)
    (self.workAreaJTreeJPanel.repaint)
    None)
  (defn mouseEntered [self #^ MouseEvent mouseEvent]
    (import org.allbinary.graphics.j2me.StatusFactory [StatusFactory])
    (. (StatusFactory.getInstance) (setStatusNoLog (self.logMouseEvent mouseEvent)))
    None)
  (defn mouseExited [self #^ MouseEvent mouseEvent]
    (import org.allbinary.graphics.j2me.StatusFactory [StatusFactory])
    (. (StatusFactory.getInstance) (setStatusNoLog (self.logMouseEvent mouseEvent)))
    None)
  (defn mousePressed [self #^ MouseEvent mouseEvent]
    (import org.allbinary.graphics.j2me.StatusFactory [StatusFactory])
    (import org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface [GraphicItemInterface])
    (import org.allbinary.graphics.j2me.workarea.tools.MouseStrings [MouseStrings])
    (. (StatusFactory.getInstance) (setStatusNoLog (+ (if (is-not (setx _js (. (MouseStrings.getInstance) MOUSE_PRESSED_LABEL)) None) _js "null") (if (is-not (setx _js (self.logMouseEvent mouseEvent)) None) _js "null"))))
    (when (is-not (self.getSelectedTool) None)
      (setv graphicItem (self.getSelectedTool))
      (graphicItem.mousePressed mouseEvent (self.getXPixelsPerWorkAreaPixel) (self.getYPixelsPerWorkAreaPixel)))
    (self.requestFocus)
    (setv self.grid.isChanged True)
    (self.repaint)
    None)
  (defn mouseReleased [self #^ MouseEvent mouseEvent]
    (import org.allbinary.graphics.j2me.StatusFactory [StatusFactory])
    (import org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface [GraphicItemInterface])
    (import org.allbinary.graphics.j2me.workarea.tools.MouseStrings [MouseStrings])
    (. (StatusFactory.getInstance) (setStatusNoLog (+ (if (is-not (setx _js (. (MouseStrings.getInstance) MOUSE_RELEASED_LABEL)) None) _js "null") (if (is-not (setx _js (self.logMouseEvent mouseEvent)) None) _js "null"))))
    (setv graphicItem (self.getSelectedTool))
    (when (is-not graphicItem None)
      (graphicItem.mouseReleased mouseEvent (self.getXPixelsPerWorkAreaPixel) (self.getYPixelsPerWorkAreaPixel)))
    (self.requestFocus)
    (setv self.grid.isChanged True)
    (self.repaint)
    None)
  (defn mouseDragged [self #^ MouseEvent mouseEvent]
    (import org.allbinary.graphics.j2me.StatusFactory [StatusFactory])
    (import org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface [GraphicItemInterface])
    (import org.allbinary.graphics.j2me.workarea.tools.MouseStrings [MouseStrings])
    (. (StatusFactory.getInstance) (setStatusNoLog (+ (if (is-not (setx _js (. (MouseStrings.getInstance) MOUSE_DRAGGED_LABEL)) None) _js "null") (if (is-not (setx _js (self.logMouseEvent mouseEvent)) None) _js "null"))))
    (setv graphicItem (self.getSelectedTool))
    (when (is-not graphicItem None)
      (graphicItem.mouseDragged mouseEvent (self.getXPixelsPerWorkAreaPixel) (self.getYPixelsPerWorkAreaPixel)))
    (self.requestFocus)
    (setv self.grid.isChanged True)
    (self.repaint)
    None)
  (defn mouseMoved [self #^ MouseEvent mouseEvent]
    (import org.allbinary.graphics.j2me.StatusFactory [StatusFactory])
    (import org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface [GraphicItemInterface])
    (import org.allbinary.graphics.j2me.workarea.tools.MouseStrings [MouseStrings])
    (. (StatusFactory.getInstance) (setStatusNoLog (+ (if (is-not (setx _js (. (MouseStrings.getInstance) MOUSE_MOVED_LABEL)) None) _js "null") (if (is-not (setx _js (self.logMouseEvent mouseEvent)) None) _js "null"))))
    (when (and (is-not (self.getSelectedTool) None) (java_predicate (self.getSelectedTool) "isActive"))
      (setv graphicItem (self.getSelectedTool))
      (graphicItem.mouseMoved mouseEvent (self.getXPixelsPerWorkAreaPixel) (self.getYPixelsPerWorkAreaPixel)))
    (self.requestFocus)
    (setv self.grid.isChanged True)
    (self.repaint)
    None)
  (defn logMouseEvent [self #^ MouseEvent mouseEvent]
    (import org.allbinary.logic.string.StringMaker [StringMaker])
    (import org.allbinary.math.PositionStrings [PositionStrings])
    (import org.allbinary.string.CommonSeps [CommonSeps])
    (setv stringBuffer (StringMaker))
    (stringBuffer.append (. (PositionStrings.getInstance) X_LABEL))
    (stringBuffer.appendint (int (java_divide (mouseEvent.getX) (self.getXPixelsPerWorkAreaPixel))))
    (stringBuffer.append (. (CommonSeps.getInstance) SPACE))
    (stringBuffer.append (. (PositionStrings.getInstance) Y_LABEL))
    (stringBuffer.appendint (int (java_divide (mouseEvent.getY) (self.getYPixelsPerWorkAreaPixel))))
    (return (str stringBuffer)))
  (defn keyPressed [self #^ KeyEvent keyEvent]
    (import org.allbinary.graphics.j2me.StatusFactory [StatusFactory])
    (import org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface [GraphicItemInterface])
    (import org.allbinary.string.CommonStrings [CommonStrings])
    (. (StatusFactory.getInstance) (setStatus "Key Pressed"))
    (try
      (setv graphicItemArray (. (self.graphicItemHashMap.keySet) (toArray)))
      (setv size (len graphicItemArray))
      (for [index (range 0 size)]
        (setv graphicItemInterface (self.graphicItemHashMap.get (get graphicItemArray index)))
        (setv keyCode (keyEvent.getKeyCode))
        (when (java_predicate graphicItemInterface "isActive")
          (cond
            (= keyCode keyEvent.VK_UP)
              (graphicItemInterface.translate 0 (- 1))
            (= keyCode keyEvent.VK_DOWN)
              (graphicItemInterface.translate 0 1)
            (= keyCode keyEvent.VK_LEFT)
              (graphicItemInterface.translate (- 1) 0)
            (= keyCode keyEvent.VK_RIGHT)
              (graphicItemInterface.translate 1 0))))
      (except [e Exception]
        (setv commonStrings (CommonStrings.getInstance))
        (self.logUtil.put commonStrings.EXCEPTION self self.gameInputStrings.KEY_PRESSED e)))
    (if (and (is-not (self.getSelectedTool) None) (java_predicate (self.getSelectedTool) "isActive"))
      (do
        (. (StatusFactory.getInstance) (setStatus "Key Pressed for Tool"))
        (setv graphicItem (self.getSelectedTool))
        (graphicItem.keyPressed keyEvent))
      (self.setNewTool))
    (setv self.grid.isChanged True)
    (self.repaint)
    None)
  (defn keyReleased [self #^ KeyEvent keyEvent]
    None)
  (defn keyTyped [self #^ KeyEvent keyEvent]
    None)
  (defn delete [self #^ MyGraphicItemEvent evt]
    (import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent [MyGraphicItemEvent])
    (. (self.getGraphicItemHashMap) (remove (evt.getTreeNode)))
    (self.workAreaJTreeJPanel.updateTree)
    (self.workAreaJTreeJPanel.expand)
    (self.workAreaJTreeJPanel.repaint)
    None)
  (defn deselect [self #^ MyGraphicItemEvent evt]
    (import org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface [GraphicItemInterface])
    (import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent [MyGraphicItemEvent])
    (setv graphicItemInterface (. (self.getGraphicItemHashMap) (get (evt.getTreeNode))))
    (when (is-not graphicItemInterface None)
      (graphicItemInterface.setColor Color.WHITE)
      (graphicItemInterface.deactivate)
      (self.workAreaJTreeJPanel.repaint))
    None)
  (defn highlight [self #^ MyGraphicItemEvent evt]
    (import org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface [GraphicItemInterface])
    (import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent [MyGraphicItemEvent])
    (setv graphicItemInterface (. (self.getGraphicItemHashMap) (get (evt.getTreeNode))))
    (when (is-not graphicItemInterface None)
      (graphicItemInterface.setColor Color.YELLOW)
      (graphicItemInterface.activate)
      (self.workAreaJTreeJPanel.repaint))
    None)
  (defn duplicate_j0 [self]
    (setv newCanvasJPanel (CanvasJPanel self.workAreaJTreeJPanel (self.getSize) (. (self.getCanvasDimension) (getWidth)) (. (self.getCanvasDimension) (getHeight))))
    (newCanvasJPanel.setGrid (. (self.getGrid) (getGrid)))
    (newCanvasJPanel.setAngle (self.getAngle))
    (newCanvasJPanel.duplicateGraphicItemHashMap (self.getGraphicItemHashMap))
    (self.workAreaJTreeJPanel.updateTree)
    (self.workAreaJTreeJPanel.expand)
    (self.workAreaJTreeJPanel.repaint)
    (return newCanvasJPanel))
  (defn duplicate_j1 [self #^ MyGraphicItemEvent event]
    (import org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface [GraphicItemInterface])
    (import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent [MyGraphicItemEvent])
    (setv treeNode (event.getTreeNode))
    (setv graphicItem (. (self.getGraphicItemHashMap) (get treeNode)))
    (when (is-not graphicItem None)
      (self.duplicateGraphicItem graphicItem)
      (self.workAreaJTreeJPanel.updateTree)
      (self.workAreaJTreeJPanel.expand)
      (self.workAreaJTreeJPanel.repaint))
    None)
  (defn duplicate [self #* args]
    (setv implementation (__class__.__dict__.get (+ "duplicate_j" (str (len args)))))
    (when (is-not implementation None)
      (return ((implementation.__get__ self __class__) #* args)))
    (return (. (super) (duplicate #* args))))
  (defn rotate [self #^ MyGraphicItemEvent event]
    (import org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface [GraphicItemInterface])
    (import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent [MyGraphicItemEvent])
    (setv treeNode (event.getTreeNode))
    (setv graphicItem (. (self.getGraphicItemHashMap) (get treeNode)))
    (when (is-not graphicItem None)
      (graphicItem.addAngle (event.getAngle)))
    None)
  (defn getCanvasDimension [self]
    (return self.canvasDimension))
  (defn setCanvasDimension [self #^ IntegerDimension canvasDimension]
    (setv self.canvasDimension canvasDimension)
    None)
  (defn getGrid [self]
    (return self.grid)))

; from java.awt.Color import Color
; from java.awt.Dimension import Dimension
; from java.awt.Graphics import Graphics
; from java.util.HashMap import HashMap
; from javax.swing.tree.DefaultMutableTreeNode import DefaultMutableTreeNode
; from javax.swing.tree.MutableTreeNode import MutableTreeNode
; from org.allbinary.animation.VectorExplosionGenerator import VectorExplosionGenerator
; from org.allbinary.animation.VectorMirrorGenerator import VectorMirrorGenerator
; from org.allbinary.animation.vector.VectorCenterGenerator import VectorCenterGenerator
; from org.allbinary.game.input.GameInputStrings import GameInputStrings
; from org.allbinary.graphics.GPoint import GPoint
; from org.allbinary.graphics.PointFactory import PointFactory
; from org.allbinary.graphics.color.BasicColorFactory import BasicColorFactory
; from org.allbinary.graphics.j2me.GraphicsException import GraphicsException
; from org.allbinary.graphics.j2me.StatusFactory import StatusFactory
; from org.allbinary.graphics.j2me.workarea.WorkAreaJTreeJPanel import WorkAreaJTreeJPanel
; from org.allbinary.graphics.j2me.workarea.tools.GraphicItemFactory import GraphicItemFactory
; from org.allbinary.graphics.j2me.workarea.tools.GraphicItemInterface import GraphicItemInterface
; from org.allbinary.graphics.j2me.workarea.tools.LinesGraphicItem import LinesGraphicItem
; from org.allbinary.graphics.j2me.workarea.tools.MouseStrings import MouseStrings
; from org.allbinary.graphics.j2me.workarea.tools.Points import Points
; from org.allbinary.graphics.j2me.workarea.tools.ToolFactory import ToolFactory
; from org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent import MyGraphicItemEvent
; from org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventService import MyGraphicItemEventService
; from org.allbinary.graphics.pipeline.RandomRotationFactory import RandomRotationFactory
; from org.allbinary.log.LOGGING import LOGGING
; from org.allbinary.logic.StdUtil import StdUtil
; from org.allbinary.logic.communication.log.GuiLog import GuiLog
; from org.allbinary.logic.communication.log.LogUtil import LogUtil
; from org.allbinary.logic.string.StringMaker import StringMaker
; from org.allbinary.math.PositionStrings import PositionStrings
; from org.allbinary.string.CommonSeps import CommonSeps
; from org.allbinary.string.CommonStrings import CommonStrings
; from org.allbinary.util.BasicArrayList import BasicArrayList
; from org.allbinary.util.BasicArrayListD import BasicArrayListD
; from org.w3c.dom.Node import Node
; from java.awt.GridLayout import GridLayout
; from java.awt.event.KeyEvent import KeyEvent
; from java.awt.event.MouseEvent import MouseEvent
(defn _CanvasJPanel_gridColor []
  (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
  (return (Color (int (. (BasicColorFactory.getInstance) WHITE)))))

(lazy_static CanvasJPanel "gridColor" _CanvasJPanel_gridColor)
(defn _CanvasJPanel_backgroundColor []
  (import org.allbinary.graphics.color.BasicColorFactory [BasicColorFactory])
  (return (Color (int (. (BasicColorFactory.getInstance) CLEAR_COLOR)))))

(lazy_static CanvasJPanel "backgroundColor" _CanvasJPanel_backgroundColor)

