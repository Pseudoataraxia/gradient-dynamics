# From crossings to prediction

[Gradient Dynamics in Tame Geometry](../README.md) · Working notes for a mathematical position paper · 16 December 2026

**How much of a trajectory's future can we infer from the equation, the initial data and a finite record of its motion?** Our route to this question began with a classifier. A training loss can settle while two class scores remain nearly tied. Can their order keep changing? If it eventually settles, how long might we have to wait?

These are research questions. The [statement catalogue](../STATEMENTS.md) records the specific propositions proposed in the first release. This note asks what we would still want to know if those propositions held.

## A single crossing can take arbitrarily long

Consider Euclidean gradient descent in continuous time for the quadratic potential

$$
V(x,y) = (x^2 + (1+δ)y^2)/2, \qquad (x(0),y(0))=(1,2).
$$

For any positive δ, the ratio y/x equals twice the exponential of −δt. The two coordinates exchange order exactly once, at time log(2)/δ. At δ = 0, they never exchange order.

This family has a common crossing bound of one. Yet any proposed observation horizon misses the crossing for some positive δ. If all we know about δ is an interval containing zero and positive values arbitrarily close to zero, the future ordering can remain undecided.

The example is elementary. It gives a standard against which to judge more ambitious results. Which quantity in a coupled system plays the role of δ? Can we estimate it before the crossing, with enough precision to make a decision?

## How the programme changed

### 1. From a limiting direction to a record of events

A trajectory may approach a direction tangent to a decision boundary. Its direction alone then leaves the side of the boundary undetermined. We began to study the times at which a test on the state and time holds. [S01 and S02](../STATEMENTS.md#non-oscillation) distinguish finiteness for each trajectory from a bound shared by an entire family.

### 2. From a family of trajectories to the geometry of the flow

Let Φ(t,a) denote the state at time t from the initial point a, wherever the solution exists and is unique. What new sets become definable when we add the graph of Φ to the language used to describe the equation? Varying a lets us ask about whole basins of attraction. Comparing several times introduces further questions that a one-time crossing count leaves open.

### 3. From eventual order to asymptotic scales

For equations built from restricted analytic functions, exponentials and logarithms, can the dimension and the nesting of operations bound the scales that occur in a solution? What changes when we differentiate the solution with respect to its initial point or a model parameter?

An earlier formulation asked which proposed expansions a real solution could realize. A researcher starting with data faces an earlier difficulty. How would they know which expansion to propose? We now separate four tasks.

1. Restrict the possible forms using the equation.
2. Determine which forms a real trajectory can realize.
3. Identify the branch selected by a specified initial condition.
4. Bound the error at the time when a prediction is needed.

A useful test would start with a model and a range of initial conditions, then give a time interval in which two specified scores must exchange order, or certify that they cannot do so within a given budget.

### 4. From motion to what an observer can detect

Which changes in state can a collection of bounded measurements detect? We are studying the relation between the differentials of these measurements at a point and the variation they accumulate along a path. A practical question is how much information survives when only some outputs are recorded. A mathematical question is whether the same underlying structure explains both kinds of information.

### 5. From excluding oscillation to describing it

A rotating system can cross the same boundary forever. We can still ask whether it eventually visits a finite collection of regions in the same order on each turn. What hypotheses on the equation make such a prediction possible? The phase must be specified independently of the pattern we want to explain.

## A test for the next revision

Return to the classifier. Suppose two candidate explanations agree on the loss and predict different future class rankings. Which additional measurement, change of initialization or observation time could distinguish them? A useful answer should state what the observer knows, what they can change, and how much uncertainty the conclusion tolerates.

Our starting point is continuous gradient flow. Discrete updates, momentum and sampling noise each require their own justification.

[How we revise the programme](RESEARCH-PRACTICE.md) · [Proposed statements](../STATEMENTS.md)
