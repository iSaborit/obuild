(** [parse_string content] parses a TOML string containing [[rule.<name>]]
    sections into a list of abstract [Rule.t] values. Returns [Error msg] if
    the TOML syntax is invalid or required rule fields are missing/malformed. *)
val parse_string : string -> (Rule.t list, string) result

(** [parse_file path] reads the file at [path] and parses it with
    {!parse_string}. Returns [Error msg] if the file does not exist or cannot
    be parsed. *)
val parse_file : string -> (Rule.t list, string) result
