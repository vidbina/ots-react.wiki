# Graph

In order to provide the necessary functionalities there are essentially two
core problems that need to be solved:

 - representation of a directed graph, which allows for secure vertex and edge
 removal within reasonable time
 - retrieval of node by coordinates or proximity to coordinates
 - tight coupling between coordinates and graph vertexes

Considering that the UI for the simulator serves a different purpose to the
engine calculating the simulation steps, different design criteria apply to
the two products.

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
the case of the engine. Adding edges and vertexes is one of the primary uses
of the user interface.

In the following examples we will be referring to the next image to discuss
some approaches that may demonstrate the pros and cons of different
representation strategies.

![simple graph](demo.svg)

## Adding Vertex
$S = {}$

## Removing Vertex

## Retrieval by Coordinates

## Coupling

## Sources

 - [Cornell CS211 Lecture 22 Slides](http://www.cs.cornell.edu/courses/cs211/2006fa/Lectures/L22-More%20Graphs/L22cs211fa06.pdf)
