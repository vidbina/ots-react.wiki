# Flow

Out of multiple discussions with users of comparable systems it became
apparent that there are certain actions which need to be simple in a tool of
choice:

 1. adding of nodes
 2. connecting of links between nodes
 3. modifying of nodes (by dragging)
 4. adding of overlays (allowing for the tracing of maps or portions thereof)

## Modes

In order to facilitate the different action required by a graph editing tool,
the application will need to support multiple modes. This section explains
which modes are to be developed and how each mode is expected to behave. Upon
starting of the application the active mode is the _draw mode_.

### Draw Mode

In draw mode users manipulate the graph by drawing new nodes and elements into
the workspace.

 - A click on a node selects a node for further manipulation
 - A click on a blank space in _draw mode_ results to a new node being drawn.
 - Dragging from within a node to outside the node in _draw mode_ results to a
 new node being created which follows the cursor and is fixed upon release.
 - Dragging from outside a node creates a new node at the origin of the drag
 action, linked to a node that follows the cursor until released.
 - Dragging from within a node to another node creates a link between the
 two nodes.

### Move Mode

In _move mode_ users manipulate the graph by moving nodes to new positions by
dragging them to the intended location.

 - A click on a node selects a node for further manipulation
 - A click on a blank space in _move mode_ results to background being selected.
 - Dragging from within a node to outside the node in _move mode_ moves the node
 along with the cursor to be repositioned wherever released.
 - Dragging from outside a node moved the entire workspace in a manner
 comparable to pan behavior.

## Examples
 
## Adding of Nodes

Upon opening the application the workspace will allow the adding of a node
simply by clicking anywhere on the workspace. The node drawing behavior should
be as follows:

 1. clicking on a blank section of the workspace adds a new node under the
 mouse cursor
 2. clicking and dragging from an existing node creates a new node, linked to
 the originating node, that follows the cursor and is fixed upon release
 3. dragging a node over another node merges the two nodes into a single node
 after the user has confirmed the intent to complete such an operation

Point 2 means that moving a node by simply dragging isn't possibly unless the
application is switched into the "move" move.
