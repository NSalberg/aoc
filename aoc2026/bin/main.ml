(* bin/main.ml *)


let () = 
  print_endline ("Hello, " ^ Day1.Day1.part1 "world")
  

let read_file filename =
  In_channel.with_open_text filename In_channel.input_all
