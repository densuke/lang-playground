functor
import
   System
define
   fun lazy {Ints N}         % lazy: 必要になるまで計算しない
      N | {Ints N+1}
   end
   Xs = {Ints 1}             % 無限に続くリスト。ここでは何も計算しない
   {System.showInfo Xs.1 # " " # Xs.2.1 # " " # Xs.2.2.1}
end
