functor
import
   System
define
   fun {Gen N Max}
      if N > Max then nil else N | {Gen N+1 Max} end
   end
   fun {Square Xs}
      case Xs of nil then nil
      [] X|Xr then X*X | {Square Xr} end
   end
   Xs Ys
   thread Xs = {Gen 1 5} end     % 数を作る流れ
   thread Ys = {Square Xs} end   % 2 乗にする流れ。Xs が届くたびに進む
   {ForAll Ys proc {$ Y} {System.showInfo Y} end}
end
