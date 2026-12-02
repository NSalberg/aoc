
type answer =
  | Int of int
  | String of string

module type SOLUTION = sig
  val part1 : string -> answer
  val part2 : string -> answer

  val day : int
  val year : int
end

let greet name =
  print_endline ("Hello, " ^ name)

module Day1 : SOLUTION = struct
  let day = 1
  let year = 2026


  let counter (tbl : (int, int) Hashtbl.t) (item : int) = match Hashtbl.find_opt tbl item with 
  | Some count ->  Hashtbl.replace tbl item (count + 1) 
  | None -> Hashtbl.replace tbl item 1

  let most_common (tbl : (int, int) Hashtbl.t) (n: int): 'a list = Hashtbl.to_seq  tbl 
    |> List.of_seq |> List.sort (fun (_,a) (_,b) -> compare a b) |> List.filteri (fun i _ -> i < n) 

  let part1 input = 
    (* sml way: let int_list = List.map int_of_string (String.split_on_char '\n' input) in *)
    let hshtable = Hashtbl.create 1000 in 
    let () = input 
    |> String.split_on_char '\n' 
    |> List.map int_of_string 
    |> List.iter (counter hshtable) in
    let top3 = most_common hshtable 3 in 
    Int (List.fold_left (fun ans (a,_) -> ans * a) 1 top3)





  let part2 input = Int 0
end



