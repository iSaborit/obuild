(*
 * La mama del lucas tiene una polla, que ya la qUisiera yo...
 * ...me dio pena por su padre, el dia que se enteró.
 * ¡Que fué el dia de bodas! ¿Quién se iba a imaginar?
 * Que iba a ser a su padre, a quién iban a encular.
 *)

type path = string
type cmd = string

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
