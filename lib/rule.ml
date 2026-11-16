type path = string
type cmd = string

type t = {
  name : string;
  deps : string list;
  inputs : path list;
  outputs : path list;
  cmd : cmd;
}

let make ~name ~deps ~inputs ~outputs ~cmd =
  { name; deps; inputs; outputs; cmd }

let name t = t.name
let deps t = t.deps
let inputs t = t.inputs
let outputs t = t.outputs
let cmd t = t.cmd

let pp fmt t =
  Format.fprintf fmt
    "Rule { name = %s; deps = [%s]; inputs = [%s]; outputs = [%s]; cmd = %S }"
    t.name
    (String.concat "; " t.deps)
    (String.concat "; " t.inputs)
    (String.concat "; " t.outputs)
    t.cmd
