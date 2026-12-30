# Changelog

## 3.13.3 - Pen Pressured Polygon Brush

### Added

- Pen pressure support for polygon brush tool (experimental)

### Changed

- Fix svg import with dereferenced clip path via href
- Removed shape pivot reset in svg importer


## 3.12.1 - The Pen Tool

### Added

- The [pen tool](https://github.com/Teaching-myself-Godot/ez-curved-lines-2d#the-pen-tool)
- Batch insert key frames button for width curve

## 3.11.4

### Added

- Edit Tool: select the end point to add new points from by using shift + click on this point
- A hint line is now shown when holding control to add points
- Edit Tool: Select all points using Shift + A
- Hold Ctrl + drag after adding a new point to adjust its curve handles
- Hold Ctrl + Alt + drag after adding a new point to adjust only its outbound
- Allow curve handles to be edited for start- and endpoint as well
- Drag start- and endpoint over each other to close a curve
- Add basic drag support for pen devices
- Create empty shape with one point using Ctrl + Click when a non-ScalableVectorShape2D node is selected
- Add point will snap to a position at a 5° angle relative to the point it is added after while shift is held
- Drag curve handle will snap to a position at a 5° angle relative to its owning point while shift is held
- Move point(s) will snap to a position at a 5° degree angle relative relative to its current position shift is held
- Translate points will move point positions with respect to a common origin that is moved at a 5° angle relative to its previous position when shift is held
- Make moving distance of shape with arrow keys in edit mode while holding shift configurable (Nudge)
- Move selected points using arrow keys (nudge distance while holding shift)

### Changed

- ⚠️ Shift + Mousewheel to resize shape has been removed, was made redundant by the resize tool (C)
- ⚠️ Shift + Click to add/remove a point to/from multiple selection in stead of Ctrl + Shift + Click
- ⚠️ Alt + Drag out from a point to create curve handles in stead of Shift + Drag
- ⚠️ Alt + Drag to move curve handles mirrored in stead of Shift + Drag
- ⚠️ Alt + Right Click to set global position of point & handle in stead of Alt + Left Click
- ⚠️ Alt + Right Click on the edge of a shape subdivides its curve in stead of Double Click
- ⚠️ Rotate points tool snaps all point which are rotated at 5° degree steps when using Shift in stead of Ctrl
- ⚠️ Rotate points tool changes origin using Ctrl in stead of Shift
- ⚠️ Scale points tool uses Ctrl to scale out from origin in stead of Shift
- Bugfix: Deformation map stays in tact when adding points
- Bugfix: Import SVG at runtime works again after building (regression was caused by grease pencil experiment using EditorInterface class)
- Bugfix: Prevents array out of bounds for svg import with path data attributes H, V, h, and v
- Bugfix: Prevent slight snapping when move the begin+end point of a closed shape
- Bugfix: Show closed shape indicator as hint when moving endpoint over startpoint
- Bugfix: Removed drawing hint on invisible closing segment of open curve
- Bugfix: Can now leave width curve editor by pressing Q shortcut

## 3.10.2

### Added

- New geometric operations tool button in create tab
- Regression fix: editing `clip_paths` array via inspector works again

### Removed

- ⚠️ Removed shortcuts to make cut-outs, merges and clips in edit mode

## 3.9.1 - Grease Pencil Flipbook

### Added

- Import SVG File tab: when an animated SVG file from the Grease Pencil SVG exporter is recognized you get the choice to import it as a flip-book style, autoscaling, animation
- `ScalableVectorShape2D.auto_fix_self_intersections`: a setting that uses merge_polygons to fix self-intersections in Polygon2D (common with grease pencil strokes)

### Changed

- Patched autoscaling gui helper (again)

## 3.8.1 - Hold Toggling

### Added

- After holding the shortcut of an edit mode for 500ms it automatically toggles back to the previous mode you were using.
- Shortcut 'Shift + R' to open the rectangle tool
- Shortcut 'O' (not zero, but "letter o") to open the ellipse tool
- Dragging the temporary pivot with mouse when using rotate and resize tool


### Changed

- Selecting by click is easier: topmost shape in draw order is now selected by default
- Small performance improvent when selecting via click
- Temporary pivot is only shown for rotate and resize tool
- Rotate and Resize tool share the same temporary pivot
- Using shift while rotating and resizing now uses the origin of the shape, while the temporary pivot is the default
- When multiple points are selected, the temporary automatically centers inside the subselection by default
- When using one of the drawing tools (rectangle, ellipse, brush, and pencil), the other tools are not disabled, even while the selected shape being drawn on is not a ScalableVectorShape2D
- When "keep drawing" / "create another" is checked in the draw modes, upon toggling to another mode, the last drawn shape is now selected automatically
- Width curve tool is always enabled, even if the shape has no Line2D stroke. A hint message is shown next to the cursor in stead
- Regression bugfix: the "Create empty shape" button is reconnected so it works again


## 3.7.2 - Dedicated Width Curve Tool

### Added

- Dedicated width curve (line thickness) editing tool in create tab (shortcut: Shift + W when in edit mode)
- Width curve handles can now move perpendicular to the line being edited
- Start and end point of a looped curve now match thickness (best effort)

### Changed

- The Import SVG at runtime example script now uses "Keep File" mode for its example svg
- This is also better documented in the readme now
- Bugfix: prevent error message when missing a Line2D upon closing the curve

### Removed

- ⚠️ Using ctrl + mousewheel to edit the width curve has been removed

## 3.6.1 - Select Multiple Points

### Added

- Select multiple points in edit mode (Q) using Shift + Drag
- Deselect multiple points using Alt + Shift + Drag
- Toggle selected point using Ctrl + Shift + Click on point
- Move multiple points by dragging
- Move only selected points with translate tool
- Rotate only selected points with rotate tool
- Scale only selected points with resize tool
- Set temporary pivot with rotate tool and scale tool using alt + click
- Rotate around / Scale out from temporary pivot using shift + drag 

### Changed

- Bugfix SVG Importer: support for `display: none` style property re-added
- Bugfix SVG Importer: `<use>` node now includes children of dereferenced node
- Bugfix SVG Importer: treat line feeds, newlines and tab characters as normal space delimiter in number lists and path data attribute
- Usability Fix closing a curve: keep geometry in tact by closing a loop via adding a new segment (like before)
- Usability Fix breaking open a curve: keep geometry in tact by only displacing the newly introduced end point

## 3.5.1 - Make Unique with Ctrl + U

### Added

- Use the shortcut `Ctrl + U` to make all the curves, arcs and gradients of your selected shape and its descendants unique (especially handy after duplicating a branch with `Ctrl + D`)
- Use `Ctrl + [` and `Ctrl + ]` to move `ScalableVectorShape2D` below / above (i.e. front / back in draw order) a sibling `ScalableVectorShape2D` (only works when shapes share the same parent)

### Changed

- Fixed alignment bug when creating rectangle and create ellipse in a subviewport by dragging

## 3.4.0 - Copy Styles / Take a Break

### Added

- Copy + Paste styling properties from/to a selected ScalableVectorShape2D (colors, stroke width, line width curve, etc) using Ctrl+Alt+C and Ctrl+Alt+V
- Paste to multiple shapes using the button in the bottom dock under Color Tools
- Break a closed curve at any point in the loop in stead of only at the 'joining point' of point 0 and point N (where N = the amount of points in the curve minus one)


## 3.3.2 - Find / Replace color

### Added

- Color tools button in bottom dock with the Find / Replace color form

### Changed

- Color stops are retained when toggling between radial and linear gradient
- Bugfix SVG import: polygon, polyline and path now all support quirky number lists like this one: `"10, 15.20.8 -11,15-25+75 4.2e3"`
- Fix: Prevent pencil strokes with one point from being created
- Fix: Prevent changing selected shape's colors/strokes while a draw-tool is active
- Fix: Synchronize colors and strokes with selected shape in bottom dock when appropriate for selected tool
- Fix: Also draw stroke hint for brush tool when mouse button is not pressed

## 3.2.0 - Property Editors

### Added

- Set pivot tool with global pivot position editor in bottom dock
- Property editors in bottom dock for offset, size, radius, spin, position, scale, rotation and skew

### Changed

- Set pivot can now snap to grid
- Changing the pivot does not change position of direct child ScalableVectorShape2D anymore

## 3.1.0 - Shiny Sizing 

### Added

- Click and drag to create a new shape of variable size
- Resize shapes out from the topleft by default in stead of out from the center
- Hold Ctrl/Cmd key to resize out from center
- Checkbox to pick offset position (center versus top/left) in create rectangle and create ellipse form

### Changed

- Replaces "Create as Path" buttons with "As Path" checkbox so creation of rects and ellipses as path by clicking and dragging is possible now
- UX Fix: cannot add points to a closed shape in edit mode using Ctrl+click on a free space (only by double clicking segments and by subdividing)

## 3.0.3 - Create Tab

### Added

- A create tab most of the tools in a compact design to save screen real estate (thanks for all the hard work, @DigitalDesignDex)
- Update stroke, fill settings, paint order on currently selected shapes via bottom dock
- Make curve extraction optional for pencil, knife and brush
- Make fill-in selected parent shape optional for brush 
- Place new ellipse/rectangle by clicking
- Basic CSS parser for classes in the `<style>`-tag in order to support more svg formats
- Fix auto scaling textures using SVGTextureHelper by dropping custom Resource class (breaking change vs 2.X.X releases)

### Removed

- The old "Draw Settings" tab in the bottom dock (everything moved to the Create Tab)
- The old "Create Shapes" tab in the bottom dock (everything moved to the Create Tab)


## 2.35.2 - Snap to Grid

### Added

- Integrated grid snapping replaces the custom snap to pixel (out of scope this release: smart snapping, grid offset)

### Changed

- Bugfix: snap to grid now works correctly for the ellipse/rectangle resize handle
- Bugfix: in SVG importer floating points with leading periods stuck to preceding number are separated off in paths d attribute
- Bugfix: make export as PNG buttons match current project setting for msaa antialiasing

## 2.34.5 - Inkscape Sync

### Added

- `SyncedSVGRoot`, an opt-in helper node that keeps imported SVG synchronized with an external file by checking the md5 sum and automatically reimporting when anything changed
- Locking shapes in SVG importer now also applies when not importing as `ScalableVectorShape2D`
- A new opt-in flag to import svg `<g>`-groups as an edit group as well as `ScalableVectorShape2D` 
- Support for inkscape based pivot points mapped from the `inkscape:transform-center-{xy}` attribute
- When a shape's fill cannot be drawn due to a self-intersecting outline, show a configuration warning and highlight the self-intersections in the 2D Viewport.
- A link to the new explainer video about Inkscape SVG Sync

### Changed

- fix: `ScalableVectorShape2D` that is a descendant of a node with `"_edit_group_"` toggled on is not selected on click anymore.
- bugfix: Makes clip paths for holes connect signals correctly again after svg import
- editor performance fix: replace all instances of using node metadata to store hover state with editor plugin variables
- bugfix: when SyncedSVGRoot has a different scale / rotation, pivots are now placed correctly during reimport

## 2.33.3

### Added

- Import SVG files as nodes at runtime
- ScalableVectorShape2D now also handles `assigned_node_changed` signal at runtime
- Support for colors set by `inkscape:swatch` on strokes (thanks @claire-aware)

### Changed 

- Bugfix 4.8-dev4: new localizer for 2D editor buttons control
- Bugfix: fixes editor crash once every indeterminate of times when releasing mouse over `ScalableVectorShape2D` bounding box while dragging when another node is selected - also selection now remains on selected node. 
- Bugfix: SVG Import without `ScalableVectorShape2D` now supports undo/redo
- Fix: SVG Import no longer requires an extra parent node to apply matrix transforms

## 2.32.0 - Redemption

### Added

- The Knife tool without "vibes"! <3
- New property `extrusion_direction` for strokes. If the outline of a shape is closed, the stroke can now also be draw inside and outside of the shape's outline.
- Button to extract ScalableVectorShape2D from `Line2D`, `Polygon2D` and `CollisionPolygon2D`

### Changed

- Fixed multiple bugs with Undo/Redo by handling state of mouse hover while dragging better
- Pencil tool now also uses `BasicFit`'s curve fitting algorithm to reduce points and introduce control points (just like the polygon brush)
- Bugfix: pencil tool can now draw lines of 2 or less straight segments.
- Bugfix: BasicFit correctly identifies looped and unlooped shapes

## 2.28.2

### Added

- A new button `Bake Static Outlines` in the `DynamicOutline2D` inspector form, which generates `Line2D` nodes with a curve managed by your shape and their transforms via `RemoteTransform2D`

### Changed

- Bugfix: setting `DynamicOutline2D.merge_shapes` now queues a redraw
- Bugfix: pressing alt after undo subdivision now places the crosshair on the correct line


## 2.27.7

### Added

- Assign and manage a `Path2D` node
- Quickly reverse the direction of the `Path2D` curve with the `reversed_direction` property
- Video link and thumbnail to "Rigoberto - Drawing and Rigging" on youtube

### Changed

- Bugfix: SVG importer now supports polygons and polylines using a `point`-attribute without commas
- Fix: nodes assigned via the glue map are now also moved by the curve when it is deformed by a skeleton
- Bugfix: Fixes Error when closing a GUI scene in 4.7 and up
- Bugfix: Pencil tool no longer insta-cancels on mouse move when this mode is active: "When I am done drawing, I want to select the shape I drew to edit the points and bézier curve handles"
- Bugfix: Godot no longer freezes after creating a pencil drawing with zero points and then using undo
- Bugfix: Alt+Click on a line segment now works after releasing the left mouse button (so you're not dragging one of the curve segments instantly)
- Bugfix: No more index out of bound errors after creating an invalid arc in thin air for a shape with 0 or one point with right mouse button
- Bugfix: Godot 4.7+ no longer shows errors and (occasionally) crashes when closing a UI scene with a Control node root
- Use `viewport_control.draw_poly*(..)` for pencil edit while drawing in stead of a `ScalableVectorShape2D` node under edit
- Make brush stroke and pencil stroke undoable with one single undo (Ctrl+Z)
- Stop trying to optimize the pencil stroke's curve (never had any effect)
- Bugfix: line no longer disappears after using pencil tool when it has less than 3 points
- Reduced package size by converting video thumbnails to `webp` format
- Add links to the "New Features" video and to the discord in multiple places
- Fix: Better mousewheel handling when changing a stroke's `width_curve` 

## 2.26.1

### Added

- Creating and Editing shapes inside of a `SubViewportContainer > SubViewPort` now also works when it has another transform than identity
- Added a 3D example with an animated curve as `ViewportTexture` via `SubViewportContainer > SubViewPort`

### Changed

- Fix: pencil tool now toggles on using `Shift + N` in stead of `P`
- Fix: brush tool now toggles on using `Shift + B` in stead of `B`
- Bugfix: fixed misplacing a new shape on the root node in the subviewport detection recursion
- Bugfix: fixed misplacing the cursor on the root node in the subviewport detection recursion

## 2.25.8

⚠️ Small notice on the new skeleton rigging features: Shapes that have a `Bone2D` assigned for the entire shape may show displacement on an initial run. Saving the scene once (even without the * indicator) should fix this.

Skeleton rigging is getting more stable and more performant fast, but you can help by reporting bugs on github; especially short video's illustrating the behavior are very helpful.

### Added

- Create one outline for mutiple shapes using [`DynamicOutline2D`](https://github.com/Teaching-myself-Godot/ez-curved-lines-2d#create-one-outline-for-multiple-shapes-with-dynamicoutline2d)
- Added a warning that an animated DynamicOutline2D does not scale for production yet
- You can now toggle off `merge_shapes` in `DynamicOutline2D`, which fixes all performance issues but polylines will simply interect (when drawing behind a shape it's still very useful)
- You can now edit your shape's curve using the handles even while its points are being deformed by bones

### Changed

- Patched up transformation issues: reset global transform before `queue_draw` in stead of setting top_level to true (tested with flipping and as imported scene)
- Fixes wonky transforms when a whole bone is assigned to a shape by applying the bone's global transform
- Bugfix: when msaa 2d is enabled, use it for exporting sprite frames too
- Performance fix: changes in bone transforms tested once per bone per frame and only for assigned bones
- Performance fix: recursive func for getting the full transformation delta of a bone called only once per bone-branch per frame
- Performance fix: do not invoke _update_curve() when bone is assigned
- Bugfix: `SVGTextureHelper._set_svg_resource` now awaits `ready` signal before queueing a render (thx @Sacro).
- Bugfix: `SVSVertexMerge2D._align_vertices` now awaits `ready` signal before aligning vertices based on global position.


## 2.24.7

### Added

- Skeleton rigging (soft launch): deform `ScalableVectorShape2D` points using a `Skeleton2D` and `Bone2D`
- Rig entire `ScalableVectorShape2D`'s position and rotation against a single `Bone2D`: this disables curve deform by skeleton for this shape.
- Added warning: ⚠️ Make sure that any `AnimationPlayer`'s RESET track for this shape is removed before rigging your model to a new skeleton!
- Video link to new SVG rigging explainer

### Changed

- Fixed bug where bone vertex paint lost focus when bones were deleted
- Fixed npe bug when bone was deleted, but still referred to in deformation map
- Adds compensation for shape's rotation when first deforming
- Fixed bug that got `deformation_map` stuck in read-only mode
- Makes svg importer use `inkscape:label` attribute as node name over `id` attribute

### Removed

- "Plat Tatra!" tab
- Links to the vlog "Let's make an actual game"

## 2.23.2

### Added

- Width curve edit with ctrl+mousewheel for `Line2D` strokes

### Changed
- `ScalableVectorShape2D.fill_color` sets the polygon color on multiple selected shapes at the same time.
- Fixes Merge Mode toggle button tooltip

## 2.22.0

### Added

- Curve fitting algorithm to greatly reduce the number of points after using the polygon brush

### Changed

- Reorganized the 2D editor buttons to make more sense.


## 2.21.3

### Added

- The pencil tool!
- The brush tool! (documentation to follow)

### Changed

- Fixed bug: pencil does not leave behind empty shapes anymore
- Fixed bug: pencil tool does not continue drawing on currently selected shape after toggling off pencil mode
- Fixed bug: pencil shape position now at place of first click

## 2.20.1

### Added

- Use alt+click while hovering over an edge to add a point at the halfway-mark
- Use double-click while hovering over a shape to subdivide all its edges

### Changed

- Recalculate control points when adding a point on a curved line

## 2.19.4

### Added

- Link to My Little Pony video
- My Little Pony example scene under `res://addons/curved_lines_2d/examples/pony.tscn`
- Ability to 'merge' a point of 2 or more `ScalableVectorShape2D` nodes using a new `SVSVertexMerge2D` node
- Link to video about adding 2D MSAA anti aliasing to Compatibility Mode

### Changed

- Fixes bug: cutouts in svg import fail when multiple shapes with holes are all in one path in any order
- Fixes regression: clip-paths were overridden by holes if both clip-paths and holes were set on the same shape
- Fixes bug: custom key frame buttons now only accept animation player own by edited scene

## 2.18.4

### Added

- Automatically set an antialiasing texture for Line2D, adding Compatibility support, inspired by Calinou's Antialiased Line2D plugin (in the Scalable Vector Shapes 2D bottom dock under the Project Settings tab).
- Also set antialiasing texture for Line2D via SVG imported when checked On in the Project Settings tab
- Added link to Part VII of "Let's make an actual game"
- Added a "Play Tatra!" tab with links to online game and codeberg repository

### Changed

- Fixes `translate()` operation in the SVG importer when taking only one parameter for the x-axis
- Fixed the dead links to the Tatra Vlog (Let's make an actual game) videos
- Fixed bug: when a GUI `Control` adds a scalable SVG texture via the inspector button, while being scene root, it becomes the owner of the `SVGTextureHelper` node
- Fixes `Curve > Batch Insert Keyframes` Inspector-button for 4.6-stable

### Added

## 2.17.4

### Added
- Links to Vlog: Let's make an actual game (in the Video Explainers tab)
- Flip buttons for your `ScalableVectorShape2D`'s path / primitives next to the uniform transform buttons
- Use the new `ScalableVectorShape2D.glue_map` to assign a `Node2D` to a point in the `curve`.

### Changed
- Moved logic for image export to helper class `SVSSceneExporter.export_image`
- Moved logic for animation sprite frames export to `SVSSceneExporter.export_sprite_frames`

## 2.16.3

### Added
- Uniform transformation buttons (move/rotate/scale all points without changing `Node2D.transform`)
- The `spin` property to represent a Rectangle / Ellipse primitive's local rotation.
- The `ScalableVectorShape2D.get_center()` method, which simply returns the center of the bounding rect of the shape

### Changed
- Use `Curve2D.set_block_signals` to update all points at once in `ScalableVectorShape2D.set_ellipse_points`
- Use `Curve2D.set_block_signals` to update all points at once in `ScalableVectorShape2D.set_rect_points`
- Bugfix: collision objects and navigation region are also added when neither fill, nor stroke is assigned
- Bugfix: collision objects and navigation region are now also owned when created for a ScalableVectorShape2D that is also the scene root.
- Bugfix: rotate around natural center is now predictable by using remembering the bounding rect center before starting to rotate

## 2.15.0

### Added
- Auto-scaling for SVG image icons on GUI controls (`Button`, `TextureButton`, `TextureRect`) using `SVGTextureHelper` (thank you to @kcfresh53)

### Changed
- Dropped class_names from GUI items in plugin itself to prevent cluttering up developers' `add node` dialog

## 2.14.3

### Added
- Bake Animation as Sprite Frames (under Advanced Editing tab) as a PNG spritesheet, or separate PNG files.
- Video explainer tab with some youtube links
- Center 2D viewport around newly created shapes...
- ...and around newly imported SVG Files

### Changed
- Bugfix: pause animation player before snapshotting sprite frame (from 2.14.0)
- Bugfix: svg importer must await first render frame before baking when not importing as `ScalableVectorShape2D`

## 2.13.4

### Changed
- Bugfix: race conditions due to unsafe pass by reference when setting `Polygon2D.polygon` in combination with `Polygon2D.polygons`
- Performance tweak: no more unnecessary invocations of `Geometry2DUtil.calculate_poly_strokes`


## 2.13.3

### Added
- New node type `AdaptableVectorShape3D` of which the shape can be changed via an assigned `ScalableVectorShape2D`
- New form `Curve Settings` added under tab `Project Settings`

### Changed
- Bugfix: svg importer now positions clip-paths correctly by using the same parent (`<g>`-node) as the clipped shape
- Bugfix: calculate polygons at max once per frame (major performance fix for animations)
- Adds tab `Project Settings`
- Moves `Editor Settings` to tab `Project Settings`
- Flags property `update_curve_at_runtime` on by default (changeable in `Curve Settings`)
- Flags property `resource_local_to_scene` on by default (changeable in `Curve Settings`)


## 2.13.0 - 2025-08-28

### Added
- Advanced tab in bottom panel with 3 export buttons usable on any type of selected node: PNG, Baked, 3D Scene
- Export as 3D scene (all Fills and Strokes are turned into `CSGPolygon2D` instances)

### Changed
- Bugfix: removed infinite recursion when exporting a scene root as 'Baked Scene'


## 2.12.3 - 2025-08-23

### Added
- You can now also use Polygon2D for Strokes using the `poly_stroke` property
- Collision Objects will now also get `CollisionPolygon2D`s for strokes
- Adds `signal polygons_updated(polygons: Array[PackedVector2Array], poly_strokes: Array[PackedVector2Array], self_ref : ScalableVectorShape2D)`

### Changed
- Reverts hiding of the Collision Polygon property field
- Fix: position of new shapes is now always Vector2.ZERO
- In the Stroke Inspector plugin, stroke properties are now edited on `ScalableVectorShape2D` in stead of its assigned `Line2D`:
  - `line.default_color` -> `stroke_color`
  - `line.width` -> `stroke_width`
  - `line.begin_cap_mode` -> `begin_cap_mode`
  - `line.end_cap_mode` -> `end_cap_mode`
  - `line.joint_mode` -> `line_joint_mode`
- ⚠️ Please note that keyframes for all these properties are now set on `ScalableVectorShape2D` directly in stead of the assigned `Line2D`
- Fix edge cases where holes resulting from geometry operations are not handled correctly
- Rat's return example uses new signal to allow all blocks sharing the same `StaticBody2D`

## 2.11.5 - 2025-18-08

### Added
- Snap to pixel when adding points
- Snap to pixel when dragging curve edges
- Snap to pixel when dragging gradient stops
- Snap to pixel when changing rx/ry and size of primitive shapes

### Changed
- Export as 'baked' scene now supports cutouts, clips and merged shapes
- Import SVG as Node2D in stead of ScalableVectorShape2D now works with cutouts, clips and merged shapes
- Export buttons moved to inspector group `ScalableVectorShape2D > Export Options` to save screen real-estate

## 2.11.3 - 2025-14-08

### Added
- SVG Importer now supports `<clipPath>`, `<use>` and embedded base64 encoded `<image>` (results may vary)

### Changed
- Use Pascal case in stead of Camel case to represent imported svg file names
- Rename dock nodes in order to reference them with unique name

## 2.11.2 - 2025-10-08

### Added
- Shortcut `Ctrl+Shift+Mousewheel` to pick cutout shape
- Shortcut `Ctrl+Shift+Right click` to change clipping operation
- 'Rat's return' (examples/rats_return.tscn) to illustrate shape manipulation programmatically
- `Export as baked scene` button.
- Flag `use_union_in_stead_of_clipping` to `ScalableVectorShape2D` which turns a cutout into a merged shape
- Convenience method `clipped_polygon_has_point(global_pos : Vector2)` to detect clicks __on__ a shape without the click being in a hole
- A bubbly cloud example to illustrate `use_union_in_stead_of_clipping`

### Changed
- Separates out the calculation of outlines and fixes most issues with it (holes within holes not working yet)
- Can now cut holes in ellipses using right click in the add shapes programatically example.

## 2.11.0 - 2025-06-08

### Added
- Preparations for svg clipPath support by adding flag `use_intersect_when_clipping` to `ScalableVectorShape2D` which turns a cutout into a clip_path by invoking `Geometry2D.intersect_polygons(...)` in stead of `Geometry2D.clip_polygons(...)`

### Changed
- Bugfix: svg importer can now also use gradients defined _after_ the element referring to it via `href`

## 2.10.4 - 2025-04-08

### Added
- Mac users can now use the Cmd key in stead of Ctrl key

### Changed
- Bugfix: SVG importer can now handle rgb() and rgba() colors for stroke and fill
- Bugfix: Style attribute of root element not is ignored anymore
- SVG importer evaluates all cutouts for a shape at once
- ScalableVectorShape2D caches outlines after tessellate and only reinvokes tessellate when the curve actually changes
- Only recalculate curve when local transform of cutout changes (cutout has to be direct child of parent for this to trigger correctly)
- Prevent global position form from being visible when plugin is enabled
- Bugfix: order of undo/redo operations fixed for dragging operations

## 2.10.2 - 2025-02-08

### Added
- You can now import an SVG file into any type of opened scene (3D, GUI, Node)
- You can now create a new ScalableVectorShape2D in any type of opened scene

### Changed
- Using uniqe names in stead of `find_node` to refer to tool controls
- SVG importer only creates cutout when initial point of follow-up path is _inside_ first shape
- Bugfix: svg transform attribute now supports multiple transform commands
- Bugfix: can now perform svg transform translate(...) with one parameter as well as two
- Bugfix: resets the cursor position of follow-up paths correcty now (after the z/Z command)
- Bugfix: SVG importer sets rx/ry values compliantly now

## 2.9.1 - 2025-27-07

### Added
- Use Ctrl+Shift+Left click to create a cutout shape for the selected shape
- One shape can have multiple cutout shapes assigned (via the `clip_paths` property)
- Cutouts can be holes, made possible by multiple polygons
- Cutouts are `ScalableVectorShape2D` nodes themselves with all the same capabilities
- A `NavigationRegion2D` can now be assigned via the `navigation_region` property
- The SVG importer now also supports cutout paths within the `d="..."` attribute (results may vary)

## 2.8.2 - 2025-21-07

### Added
- The `collision_object` property is meant to replace the `collision_polygon` property
- This will hold an assignment to a descendant of `CollisionObject2D` (`Area2D`, `StaticBody2D`, etcetera)
- This managed `CollisionObject2D` will get directly generated `Polygon2D` children from the plugin

### Changed
- The `collision_polygon` property is now marked as deprecated (but will function the same for backward compatibility)
- Bugfix: fixed parsing bug for quadratic bézier curves

### Removed
- Removed the assignment inspector form field for the `collision_polygon` property once it has been unassigned

## 2.7.1 - 2025-16-07

### Added
- Add direct arc support for ScalableVectorShape2D: moving arcs around is now much easier by replacing many points by just the 2 (start and end)
- The arcs can be dynamically manipulated via metadata fields (radius, rotation, large arc, sweep -> see: [svg specification](https://www.w3.org/TR/SVG/paths.html#PathDataEllipticalArcCommands))
- The arcs can also be animated using the `Curve Settings > Batch insert` button for key frames


### Changed
- Bugfix: fixed index out of bounds for scale-transform in svg importer.
- Removed `Rat` class_name from the rat example to prevent name conflicts.

## 2.6.6 - 2025-11-07

### Changed
- Bugfix: SVG importer can now handle negative numbers without leading whitespace
- Bugfix: SVG importer now handles multiple shapes in one svg path element

## 2.6.5 - 2025-10-07

### Added
- SVG importer now supports the arc command (fixed at 4 degree angles for now)

## 2.6.4 - 2025-01-07

### Changed
- ScalableVectorShape2D nodes can only be selected when mousedown and mouseup event registered on the same node ('click'-event)
- ScalableVectorShape2D nodes can now only be selected when they are visible
- ScalableVectorShape2D nodes can not be selected anymore when they are locked using the lock-icon
- ScalableVectorShape2D nodes can not be selected anymore when they are part of a different scene

## 2.6.3 - 2025-06-15

### Added
- Change line-capping of strokes via inspector
- Change line-joining of strokes via inspector
- Pick default line-cap and line-join modes for creating new strokes
- Maps line-join modes and line-cap modes from SVG to Godot using the importer
- Pixel snap mode checkbox, disabled by default
- Show point positions under editor hints
- Form to set exact global position for curve point and handles (in path mode)
- Export as PNG button in inspector form of ScalableVectorShape2D

### Changed
- "Show point numbers" renamed to "Show point details", also toggles position info on/off

## 2.5.2 - 2025-06-08

### Added
- Makes Rectangles editable using one size handle and two rounded corner handles
- Makes Ellipses editable using one size handle
- Adds create buttons for Rectangle as Rectangle and Ellipse as Ellipse
- ..next to exists create buttons for them as Path
- Adds a "convert to path" button in the inspector when `shape_type` is a rectangle or ellipse

### Changed

- Enhancement: newly created Rectangle has its origin at its natural center, in stead of its top/left corner
- Bugfix: gradient stop color order stays in tact after undo remove
- Bugfix: Bottom Panel is more visible after fresh install
- Bugfix: preloading replaced by loading to fix busy resource issues in inspector plugin code
- Bugfix: previewed shape has scaled stroke

### Removed
- Custom collapse / expand titles from inspector plugin forms in favour of `@export_group` annotations on `ScalableVectorShape2D`

## 2.4.3 - 2025-06-07

### Changed
- Fixed a preloading + busy device bug in inspector plugin load script

## 2.4.2 - 2025-06-05

### Added
- Batch insert key frame button for entire curve
- Batch insert key frame button for entire gradient
- Key frame button for stroke width
- Key frame button for fill stroke color
- Key frame button for fill color

### Changed
- Fixes ordering bug of gradient stop color buttons
- Reconnects import svg button to file dialog in svg importer panel

## 2.3.2 - 2025-05-31

### Added
- Adds gradient fill toggle to the inspector form
- Adds gradient stop color buttons to the inspector form
- Adds gradient start- and end handle to 2D editor
- Adds stop color handles to 2D editor
- Implements paint-order correctly in SVG importer
- Better tooltips for SVG importer
- Warning message for unsupported clipping (using 'm'- / 'M'-operator) in SVG importer

### Changed
- Bugfix: resizes the gradient texture when the bounding box changes
- Regression fix: all the SVG importer settings in the SVG importer form work again

## 2.2.1 - 2025-05-28

### Added
- Adds easier to use forms for Stroke, Fill and Collision shape to the `ScalableVectorShape2D` inspector
- Adds project settings for defaults like stroke width, stroke and fill colors, and paint order
- Separates the point numbers from the hint labels
- Saves project settings for enabling and disabling hints and viewport editing
- Shows a preview of the shape which is about to be added via the bottom panel
- Explanatory tooltips for all the fields and options that are not self-explanatory enough


## 2.1.3 - 2025-05-24

### Added
- Undo/Redo for strokes (`Line2D`) fills (`Polygon2D`) and collisions (`CollisionPolygon2D`) added with the `Generate` button in the inspector
- After Undo of creating a new shape from the bottom panel, its parent node is automatically selected again
- Resize a shape without using the `scale` property using `Shift+mousewheel`, for more pixel perfect alignment


### Changed
- Fix: after adding point on line with double click, the correct point is removed again with undo
- Fix: when a curve is closed, it stroke (the `Line2D` assigned to the `line`-property) is also closed and vice-versa
- Fix: closing a shape now works by simply adding a segement between the last and first point

## 2.1.0 - 2025-05-21

### Added
- Use `Ctrl+click` to add points to a shape faster
- Undo/Redo support for shapes from the bottom panel

### Changed
- Shapes from the bottom panel are added as child of the selected node
- When no node is selected, shapes from the bottom panel are added in the center of the viewport
- Batched Undo/Redo for all mouse drag operations
- Tooltip and ability to copy link with right click on `LinkButton` to external content


## 2.0.0 - 2025-05-19

### Added

- Custom node `ScalableVectorShape2D` introduced, enabling editing of its `Curve2D` using the mouse similar to the popular open source vector drawing program [Inkscape](https://inkscape.org/)
- Add a circle, ellipse or rectangle from the bottom panel directly
- Ability to Undo/Redo many drawing operations
- A more comprehensive manual in the [README](./README.md)

### Changed

- The custom node `DrawablePath2D` was deprecated in favor of `ScalableVectorShape2D`


## 1.3.0 - 2025-05-10

_Last stable release of EZ Curved Lines 2D_

This shipped 2 things:

- An SVG file importer, which transforms shapes into native Godot nodes
- The custom node `DrawablePath2D`, which extends from Godot's `Path2D` to use its built-in `Curve2D` editor
