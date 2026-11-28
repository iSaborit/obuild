(** Error types produced during graph construction or traversal *)
type 'v error =
  | Duplicate_node of 'v
  | Missing_dependency of { node : 'v; missing : 'v }
  | Cycle_detected of 'v list

(** Polymorphic directed graph parameterized by vertex key type [V.t]
    and node payload ['a]

    In reality, it is just a graph of Rule.t *)
module type S = sig
  type vertex
  type 'a t

  val empty : 'a t
  val add_node : vertex -> 'a -> 'a t -> ('a t, vertex error) result
  val add_edge : from:vertex -> to_:vertex -> 'a t -> ('a t, vertex error) result
  val find_data : vertex -> 'a t -> 'a option
  val dependencies : vertex -> 'a t -> vertex list

  (** Returns nodes in valid execution order (dependencies before dependents),
      or [Error (Cycle_detected path)] if a cycle exists. *)
  val topological_sort : 'a t -> (vertex list, vertex error) result

  (** Returns only the subgraph needed to build [target], in topological order. *)
  val build_plan : target:vertex -> 'a t -> (vertex list, vertex error) result

  (** Exports the graph in Graphviz DOT format for the 2-minute demo. *)
  val to_dot : ('a -> string) -> 'a t -> string
end

module Make (V : Map.OrderedType) : S with type vertex = V.t
