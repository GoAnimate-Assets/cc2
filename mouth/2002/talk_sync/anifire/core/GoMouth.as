package anifire.core
{
   import anifire.event.SpeechPitchEvent;
   import anifire.util.UtilFlash;
   import anifire.util.UtilMath;
   import flash.display.MovieClip;
   
   public class GoMouth extends MovieClip
   {
      
      public var speechMouth:MovieClip;
      
      private var _speechMouthClip:MovieClip;
      
      public function GoMouth()
      {
         super();
         this.init();
      }
      
      private function get speechMouthClip() : MovieClip
      {
         if(!this._speechMouthClip)
         {
            this._speechMouthClip = UtilFlash.getInstance(this,"speechMouth");
         }
         return this._speechMouthClip;
      }
      
      private function reset() : void
      {
         if(this.speechMouthClip)
         {
            this.speechMouthClip.visible = true;
            UtilFlash.stopFamilyAt(this.speechMouthClip,1);
         }
      }
      
      private function init() : void
      {
         this.reset();
         addEventListener(SpeechPitchEvent.PITCH,this.doPitch);
      }
      
      private function doPitch(param1:SpeechPitchEvent) : void
      {
         var _loc2_:Number = Math.floor(UtilMath.boundaryCheck(param1.value / 1000,0.1,5) * 20);
         this.doSpeech(_loc2_);
      }
      
      private function doSpeech(param1:Number) : void
      {
         if(this.speechMouthClip)
         {
            UtilFlash.stopFamilyAt(this.speechMouthClip,param1);
         }
      }
   }
}

