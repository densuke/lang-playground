functor
import
   System
define
   fun {Fib N}
      if N < 2 then N else {Fib N-1} + {Fib N-2} end
   end
   {System.showInfo {Fib 10}}
end
