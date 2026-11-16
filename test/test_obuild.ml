open Obuild

let create_rule =
  Rule.make ~name:"utils" ~deps:[]
    ~inputs:[ "utils.c"; "utils.h" ]
    ~outputs:[ "utils.o" ]
    ~cmd:"gcc -c utils.c -o utils.o"


let test_rule_pp r =
  let rendered = Format.asprintf "%a" Rule.pp r in
  let expected =
    "Rule { name = utils; deps = []; inputs = [utils.c; utils.h]; outputs = \
     [utils.o]; cmd = \"gcc -c utils.c -o utils.o\" }"
  in
  assert (rendered = expected)

let () =
  test_rule_pp create_rule ;;
