type shape =
  | Circle of float
  | Rect of float * float
  | Triangle of float * float

let area = function
  | Circle r -> 3.14159 *. r *. r
  | Rect (w, h) -> w *. h
  | Triangle (b, h) -> b *. h /. 2.

let () =
  List.iter
    (fun s -> Printf.printf "%.2f\n" (area s))
    [ Circle 1.; Rect (2., 3.); Triangle (4., 5.) ]
