functor
import
   System Property
define
   {System.showInfo "Oz " # {Property.get 'oz.version'}}
   {System.showInfo {Property.get 'platform.os'} # " " # {Property.get 'platform.arch'}}
end
