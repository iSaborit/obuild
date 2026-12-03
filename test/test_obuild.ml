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

let test_parse_file_missing () =
  match Parser.parse_file "inexistant_file.toml" with
  | Ok _ -> assert false
  | Error _ -> Printf.printf "OK!\n%!"

let test_parse_file () =
  match Parser.parse_file "test.toml" with
    | Ok x -> let rule = Rule.make ~name:"utils"
              ~deps:[ "utils.c"; "utils.h" ]
              ~inputs:[]
              ~outputs:[ "utils.o" ]
              ~cmd:"gcc -Wall -O2 -c utils.c -o utils.o"
      in
      let expected = [rule] in
      assert (x = expected)

    | Error msg -> assert false

let () =
  test_rule_pp create_rule;
  test_parse_file_missing();
  test_parse_file();;
