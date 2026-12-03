open Toml
open Rule

(* Functions to help then *)

let get_string key table =
  match Types.Table.find_opt (Types.Table.Key.of_string key) table with
  | Some (Types.TString s) -> Some s
  | _ -> None

let get_bool key table =
  match Types.Table.find_opt (Types.Table.Key.of_string key) table with
  | Some (Types.TBool b) -> Some b
  | _ -> None

(* Ça ce sera pour récupérer les valeurs comme ["utils.c", "utils.h"] *)
(* TODO: Add edge cases e.g. empty string or empty list. *)
let get_str_list key table =
  match Types.Table.find_opt (Types.Table.Key.of_string key) table with
  | Some (Types.TArray (Types.NodeString list)) -> Some list
  | _ -> None

(* Ça c'est pour récupérer les tables : à chaque fois qu'on a un truc délimité par [nomdutruc] *)
let get_table key table =
  match Types.Table.find_opt (Types.Table.Key.of_string key) table with
  | Some (Types.TTable t) -> Some t
  | _ -> None

(*
We're going to use Toml.Parser.from_filename which returns Error and its location if it is not possible to parse
and if it is possible it returns something with 'Ok'.
*)

let serialize_table table name =

  let deps =
    match get_str_list "deps" table with
    | Some d -> d
    | None -> []
  in

  let inputs =
    match get_str_list "inputs" table with
      | Some i -> i
      | None -> []
  in

  let outputs =
    match get_str_list "outputs" table with
    | Some o -> o
    | None -> []
  in

  let cmd =
    match get_string "cmd" table with
    | Some c -> c
    | None -> failwith "No command."
  in

  Rule.make ~name:name ~deps:deps
    ~inputs:inputs
    ~outputs:outputs
    ~cmd:cmd

let parse_file f =
  try
    match Parser.from_filename f with
    | `Error (msg, loc) -> Error msg

    | `Ok table_root -> match get_table "target" table_root with
      | Some table ->

        let x = Types.Table.fold (fun key valeur acc ->
          let name = Types.Table.Key.to_string key in
          match valeur with
          | Types.TTable t -> let target = serialize_table t name in target :: acc
          | _ -> acc
        ) table [] in

        Ok x

      | None -> Ok []
  with Sys_error msg -> Error msg
