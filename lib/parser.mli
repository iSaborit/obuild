val parse_file : string -> (Rule.t list, string) result

(*
We are using the type already existing :

type ('a, 'b) result =
  | Ok of 'a
  | Error of 'b

Here:

type (Rule.t list, string) result =
  | Ok of Rule.t list
  | Error of string

So we are returning one or the other (Ok or Error), but not both.
*)
