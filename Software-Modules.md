# Software Modules

The top level citizens of the OTS editor is the _Simulation_ which contains
a _Graph_ and a _Store_ which deal with the representation of the content and
the storage and retrieval of the represented content respectively. The
following sections discuss the modules which comprise the _Graph_ and _Store_
modules utilized.

In an attempt to seperate responsibilities between code modules the following
design is proposed.

<!--![Hierarchy or Software Modules](software-modules.png)-->


## Store

The store manages IO related operation, whether saved to the local storage
or web based alternatives. There are basically two operations that are
important for the store being:

 - read
 - write
 - validate (abstract and optional)

Implementations of the Store contract may implement a validation routine
which will be called after read and before write in order to be able to
handle invalid data content upon occurrence.

Simulations are saveable and readable which means that they will need to
conform to some contract that the Store handler understands through the 
_SimulationFile_ object.

## SimulationFile

A _SimulationFile_ implements the _Store_ protocol and returns a _Simulation_.
The _SimulationFile_ is not aware of the IO necessary to store or retrieve a
file, it simply translates between a _Simulation_ instance and saveable
data and performs the validations.

## Simulation

The Simulation module encapsulates all resources necessary to run an actual
simulation. This includes a representation of the graph, the related properties
and the properties of the simulation itself.

Simulations are not aware of 

## Graph

The graph handles all operations that pertain to the graph which involves:

 - adding of nodes
 - removal of nodes
 - mutation of nodes
 - creation of links
 - removal of links

<!--
The Graph object will return an instance of the graph after every operation,
which means that the Graph object will not attempt to mutate the graph.
-->

Graph adds a node
 - returns graph with node in there
   - request to remove a node
     - returns graph with node removed

### Node

 - name: a string id
 - position: Cartesian coordinates
 - angle: UNCERTAIN

### Link

 - name: a string id
 - from: a node id
 - to: a node id
 - elements: composition of the link (e.g.: lanes, separators, curbs, etc.)
 - geometry: description of the geometric properties of the link (e.g.:
 straight with a given length, arc with a given radius and angle, etc.)
 - lane properties: description of properties (e.g.: width, speed, etc.) for
 the lanes described as elements

### Property

