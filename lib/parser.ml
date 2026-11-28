open Toml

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
let parse_string s = Parser.from_string s

(* TODO

let parse_file f =
  match Parser.from_filename "config.toml" with
    | `Error (msg, _loc) ->
        Printf.eprintf "Erreur de parsing : %s\n" msg

    | `Ok table ->
      (* look for deps, inputs, outputs and cmd -> put them into a Rule.t variable *)

*)
