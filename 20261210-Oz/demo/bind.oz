functor
import
   System
define
   fun {Next} 2 end
   X
   X = 1                    % 1 回目の束縛。X は 1 になる
   {System.showInfo "X は " # X}
   try
      X = {Next}            % 2 回目の束縛。1 と 2 は同じにならないので失敗する
   catch _ then
      {System.showInfo "2 回目の束縛は失敗した"}
   end
end
