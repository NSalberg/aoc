(* bin/main.ml *)


  

let read_file filename =
  In_channel.with_open_text filename In_channel.input_all


let day1_test = read_file 

let home = Sys.getenv "HOME"

let () = Day1.print_answer (Day1.Day1.part1  (Filename.concat home "dev/aoc/aoc2026/inputs/day1_test.txt"))
let () = Day1.print_answer (Day1.Day1.part1  (Filename.concat home "dev/aoc/aoc2026/inputs/day1.txt"))
let () = Day1.print_answer (Day1.Day1.part2  (Filename.concat home "dev/aoc/aoc2026/inputs/day1_test.txt"))
let () = Day1.print_answer (Day1.Day1.part2  (Filename.concat home "dev/aoc/aoc2026/inputs/day1.txt"))

