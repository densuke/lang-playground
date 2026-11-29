functor
import
   System
define
   X Done
   thread
      {System.showInfo "X は " # X}   % X が決まるまで、ここで待つ
      Done = unit
   end
   {System.showInfo "先にこちらが出る"}
   X = 42                             % 束縛すると、待っていた側が動き出す
   {Wait Done}
end
