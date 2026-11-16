type path
type cmd

type t

val make :
  name:string ->
  deps:string list ->
  inputs:path list ->
  outputs:path list ->
  cmd:cmd ->
  t

val name : t -> string
val deps : t -> string list
val inputs : t -> string list
val outputs : t -> string list
val cmd : t -> string
val pp : Format.formatter -> t -> unit
