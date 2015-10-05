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

