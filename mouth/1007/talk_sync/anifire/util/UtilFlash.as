package anifire.util
{
   import flash.display.MovieClip;
   
   public class UtilFlash
   {
      
      private static const SPEECH_MOUTH:String = "speechMouth";
      
      public function UtilFlash()
      {
         super();
      }
      
      public static function transverseFamily(param1:MovieClip, param2:Function, param3:Array = null) : void
      {
         var _loc4_:int = 0;
         var _loc5_:MovieClip = null;
         var _loc6_:MovieClip = null;
         param2(param1);
         if(param1 is MovieClip)
         {
            _loc6_ = MovieClip(param1);
            _loc4_ = 0;
            while(_loc4_ < _loc6_.numChildren)
            {
               if(_loc6_.getChildAt(_loc4_) is MovieClip)
               {
                  _loc5_ = MovieClip(_loc6_.getChildAt(_loc4_));
                  if(!(param3 && _loc5_ && param3.indexOf(_loc5_.name) > -1))
                  {
                     UtilFlash.transverseFamily(_loc5_,param2,param3);
                  }
               }
               _loc4_++;
            }
         }
      }
      
      public static function playFamilyAt(param1:MovieClip, param2:Number) : void
      {
         stopFamilyAt(param1,param2);
         playFamily(param1);
      }
      
      public static function playFamily(param1:MovieClip) : void
      {
         var treatment:Function = null;
         var iObj:MovieClip = param1;
         treatment = function(param1:MovieClip):void
         {
            var _loc2_:MovieClip = null;
            if(param1 is MovieClip)
            {
               _loc2_ = MovieClip(param1);
               _loc2_.play();
            }
         };
         UtilFlash.transverseFamily(iObj,treatment,PARTS_NOT_CONTROL_BY_PLAYER);
      }
      
      public static function stopFamilyAt(param1:MovieClip, param2:Number) : void
      {
         var treatment:Function = null;
         var iObj:MovieClip = param1;
         var n:Number = param2;
         treatment = function(param1:MovieClip):void
         {
            var _loc2_:MovieClip = null;
            if(param1 is MovieClip)
            {
               _loc2_ = MovieClip(param1);
               _loc2_.gotoAndStop(n);
            }
         };
         UtilFlash.transverseFamily(iObj,treatment);
      }
      
      public static function getInstance(param1:MovieClip, param2:String) : MovieClip
      {
         var _loc3_:MovieClip = null;
         var _loc4_:MovieClip = null;
         var _loc5_:int = 0;
         if(param1.name == param2)
         {
            return param1;
         }
         _loc5_ = 0;
         while(_loc5_ < param1.numChildren)
         {
            if(param1.getChildAt(_loc5_) is MovieClip)
            {
               _loc4_ = MovieClip(param1.getChildAt(_loc5_));
               _loc3_ = UtilFlash.getInstance(_loc4_,param2);
               if(_loc3_ != null)
               {
                  return _loc3_;
               }
            }
            _loc5_++;
         }
         return null;
      }
      
      public static function get PARTS_NOT_CONTROL_BY_PLAYER() : Array
      {
         var _loc1_:Array = null;
         _loc1_ = new Array();
         _loc1_.push(SPEECH_MOUTH);
         return _loc1_;
      }
   }
}

