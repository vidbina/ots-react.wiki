# Graph

In order to provide the necessary functionalities there are essentially two
core problems that need to be solved:

 - representation of a directed graph, which allows for secure vertex and edge
 removal within reasonable time
 - retrieval of node by coordinates or proximity to coordinates
 - tight coupling between coordinates and graph vertexes

Considering that the UI for the simulator serves a different purpose to the
engine calculating the simulation steps, different design criteria apply to
the two products. The user interface will be less concerned with routing
issues in comparison to graph mutation. Considering the true intended use of
the interface, a careful assessment of the available
options for graph representation follows.


## Representation

For the representation of a graph an adjacency matrix, list or an edge list
may be utilized. The properties of the three options, provided the graph
$G = (V, E)$ is simple are listed in the following table:

Approach | Adjacency Matrix | Adjacency List | Edge List
---|---|---|---
Space | $O(|V|^2)$ | $O(|E|+|V|)$ | $O(|E|+|V|)$
All Edge Iteration Cost | $O(|V|^2)$ | $O(|E|+|V|)$ | $O(|E|)$
Edge between $u$ and $v$ | $O(1)$ | $O(deg(v))$ | $O(|E|)$
Adding vertex | $O(|V|^2)$ | $O(1)$ | $O(1)$
Removing vertex | $O(|V|^2)$ | $O(|E|)$ | $O(|E|)$
Adding edge to $v$| $O(1)$ | $O(1)$ | $O(1)$
Removing edge to $v$| $O(1)$ | $O(deg|$v$|)$ | $O(|E|)$

The User Interface does not deal with route optimization problems, as may be
the case of the simulation engine. The addition and removal of edges and
vertexes is expected to be one of the primary uses for the user interface and
should therefore be executed as effectively as possible.

In the following examples will be based on the graph depicted in figure
\ref{simple_graph} in order to demonstrate the pros and cons of different
representation strategies.

![simple graph\label{simple_graph}](demo.svg)

## Adding Vertex

Adding of vertexes may generally occur in tandem with the addition of new
edges as described in the following scenarios:

 - the user extends a new edge from an existing vertex
 - the user splits an existing edge into two edges connected through a vertex.

In such cases we have to consider the cost of the operation for the different
representation methods as $O(|V^2|) + O(1) := O(|V^2|)$ for adjacency matrix,
$O(1) + O(1) := O(1)$ for adjacency list and $O(1) + O(1) := O(1)$ for
edge list representations.

There are also cases imaginable in which vertexes may need to exist in
isolation to supported the following scenarios:

 - the user specifies vertexes first to connect them later
 - the user removes all edges to a given vertex

Considering an edge list representation (essentially an unordered list)
$L = \{ (1,2), (2,3), (3,4), (2, 5), (5, 4) \}$ for the graph represented in the
figure above, adding of an isolated vertex is somewhat complicated. For
encapsulation's sake appending a 1-tuple to the unordered list to could
represent an isolated vertex, however; an edge list should technically require
edges and a 1-tuple does not adequately represent an edge.
<!-- As portrayed in figure, however \ref{simple_isolv} adding $v_6$
results to $L = \{(1,2), (2,3), (3,4), (2, 5), (5, 4), (6) \}$.-->

![simple graph with isolated vertex\label{simple_isolv}](demo_add_isolated_vertex.svg)

Utilizing the adjacency matrix for representation means that graph could be
represented as a square matrix $A = \begin{pmatrix}
  E_{v_1,v_1} & E_{v_1,v_2} & E_{v_1,v_3} & E_{v_1,v_4} & E_{v_1,v_5} \\
  E_{v_2,v_1} & E_{v_2,v_2} & E_{v_2,v_3} & E_{v_2,v_4} & E_{v_2,v_5} \\
  E_{v_3,v_1} & E_{v_3,v_2} & E_{v_3,v_3} & E_{v_3,v_4} & E_{v_3,v_5} \\
  E_{v_4,v_1} & E_{v_4,v_2} & E_{v_4,v_3} & E_{v_4,v_4} & E_{v_4,v_5} \\
  E_{v_5,v_1} & E_{v_5,v_2} & E_{v_5,v_3} & E_{v_5,v_4} & E_{v_5,v_5} \\
\end{pmatrix} = \begin{pmatrix}
  0 & 1 & 0 & 0 & 0 \\
  0 & 0 & 1 & 0 & 1 \\
  0 & 0 & 0 & 1 & 0 \\
  0 & 0 & 0 & 0 & 0 \\
  0 & 0 & 0 & 1 & 0 \\
\end{pmatrix}$. The addition of an isolated edge would result an increase in
the order of the square matrix by $n$, where $n$ represents the number of new
vertexes. For the addition of the isolated vertex $v_6$ the matrix would have
to be mutated to correspond with $A = \begin{pmatrix}
  0 & 1 & 0 & 0 & 0 & 0 \\
  0 & 0 & 1 & 0 & 1 & 0 \\
  0 & 0 & 0 & 1 & 0 & 0 \\
  0 & 0 & 0 & 0 & 0 & 0 \\
  0 & 0 & 0 & 1 & 0 & 0 \\
  0 & 0 & 0 & 0 & 0 & 0 \\
\end{pmatrix}$.

The indexes of the adjacency list $A = ( \{2\}, \{3, 5\}, \{4\}, \{\}, \{4\} )$
correspond to the indexes of outbound vectors. Every set in the list represents
a set of inbound vertexes for the outbound vertex as specified by the index
(e.g.: there is a single outbound edge from $v_1$ into $v_2$ while $v_4$ has
no outbound edges). Adding of the isolated vertex $v_6$ would require the
addition of an empty set at the position for $v_6$ resulting to
$A = ( \{2\}, \{3, 5\}, \{4\}, \{\}, \{4\}, \{\} )$.

## Removing Vertex

Removing a vertex in the case of a edge list represented graph will
subsequently remove the attached edges as well. Removing $v_3$ will result to
the edge list $L = \{ (1,2), (2, 5), (5, 4) \}$

![simple graph with removed vertex\label{simple_remove}](demo_remove_vertex.svg)

In case of the adjacency matrix, the removal of an vertex is as simple as
dropping the corresponding row and column which would lead to $A = \begin{pmatrix}
  0 & 1 & 0 & 0 & 0 \\
  0 & 0 & 0 & 1 & 0 \\
  0 & 0 & 0 & 0 & 0 \\
  0 & 0 & 1 & 0 & 0 \\
  0 & 0 & 0 & 0 & 0 \\
\end{pmatrix}$.

For adjacency lists the removal of a vertex also translates into the removal
of all references to the vector such that the removal of $v_3$ would result to
$A = ( \{2\}, \{5\}, \{4\}, \{\}, \{4\}, \{\} )$.

## Adding Edge
<!--
However; adding an vertex and a corresponding link would simply mean that
a 2-tuple set is appended to the list.

matrix  where the addition of a directed edge between 2 existing
vertexes result to the change of a single entry of the matrix (.e.g: connecting
the node $v_5$ to node $v_1$ increments $a_{5,1}$) while the addition of  a new
vertex would also increments the order the order of the matrix. 

The adjacency list $A = ( \{2\}, \{3, 5\}, \{4\}, \{\}, \{4\} )$ describes
edges as an ordered list containing sets of inbound vertexes where the index
of list items corresponds to the index of an outbound vertex (e.g.: as
observable from the first element in the list, $v_1$ maintains an outbound edge
to $v_2$ while $v_4$, the 4th item in the list, maintains no outbound edges).
Adding of a new directed edge between existing vertexes is executed by
appending the corresponding inbound vertex for the new edge into the adjacency
set for the outbound vertex of that respective edge.
Adding of a directed edge to or from an as yet non-existent
vertex requires the adding of a new index to the adjacency list and appending
of the inbound vertex for the new edge into the vertex set for the outbound
vertex of that respective edge.

describes
edges as an ordered list containing sets of inbound vertexes where the index
of list items corresponds to the index of an outbound vertex (e.g.: as
observable from the first element in the list, $v_1$ maintains an outbound edge
to $v_2$ while $v_4$, the 4th item in the list, maintains no outbound edges).
Adding of a new directed edge between existing vertexes is executed by
appending the corresponding inbound vertex for the new edge into the adjacency
set for the outbound vertex of that respective edge.
Adding of a directed edge to or from an as yet non-existent
vertex requires the adding of a new index to the adjacency list and appending
of the inbound vertex for the new edge into the vertex set for the outbound
vertex of that respective edge.
-->

## Retrieval by Coordinates

## Coupling

## Sources

 - [Cornell CS211 Lecture 22 Slides](http://www.cs.cornell.edu/courses/cs211/2006fa/Lectures/L22-More%20Graphs/L22cs211fa06.pdf)
 - [Computational Geometry Lecture Notes1 HS 2012\label{cg2012}](http://www.ti.inf.ethz.ch/ew/Lehre/CG12/lecture/CG%20lecture%20notes.pdf)
 - [Graph Algorithms\label{galgs}](https://vismor.com/download/Documents/Network_Analysis/graph_algorithms.pdf)
