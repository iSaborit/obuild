type 'v error =
  | Duplicate_node of 'v
  | Missing_dependency of { node : 'v; missing : 'v }
  | Cycle_detected of 'v list

module type S = sig
  type vertex
  type 'a t

  val empty : 'a t
  val add_node : vertex -> 'a -> 'a t -> ('a t, vertex error) result
  val add_edge : from:vertex -> to_:vertex -> 'a t -> ('a t, vertex error) result
  val find_data : vertex -> 'a t -> 'a option
  val dependencies : vertex -> 'a t -> vertex list

  val topological_sort : 'a t -> (vertex list, vertex error) result

  val build_plan : target:vertex -> 'a t -> (vertex list, vertex error) result

  val to_dot : ('a -> string) -> 'a t -> string
end


module Make (V : Map.OrderedType) : S with type vertex = V.t = struct
  (* Every vertex of the nodes is of type V. In reality, this means is of type String. Rule.name <my_node_content> *)
  type vertex = V.t

  (* Here we establish a map and a set. The map indicates us the nodes (therefore, there can be only one node called the same). Also we have sets, one node can have multiple dependencies, but not to the same dependency (thats why is a set...) So, its a map with string -> set of stings kv pair. *)
  module VMap = Map.Make(V)
  module VSet = Set.Make(V)

  type 'a t = {
    nodes : 'a VMap.t;
    edges : VSet.t VMap.t;
  }

  let empty = { nodes = VMap.empty ; edges = VMap.empty }

  let add_node v data g =
    if VMap.mem v g.nodes then Error (Duplicate_node v)
    else
      Ok {
        nodes = VMap.add v data g.nodes;
        edges = VMap.add v VSet.empty g.edges;
      }

  let add_edge ~from:_ ~to_:_ _g = failwith "TODO"

  let find_data _v _g = failwith "TODO"

  let dependencies _v _g = failwith "TODO"

  let topological_sort _g = failwith "TODO"

  let build_plan ~target:_ _g = failwith "TODO"

  let to_dot _label_fn _g = failwith "TODO"

end
