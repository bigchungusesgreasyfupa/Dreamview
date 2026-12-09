package funkin.game;

import flixel.tweens.FlxTween.FlxTweenManager;
import flixel.util.FlxTimer.FlxTimerManager;
import flixel.group.FlxContainer;

/** A countdown, usually used in songs before they start. **/

class Countdown extends FlxContainer
{
    // like the directoryyy where it iss and stuffff yea
    public var type:String = "default";
    
    // yeah. we know buddy.
    public var beatLength:Int = 4;
    
    // the scale. of the sprites. fucking idiot.
    public var scale:Float = 1;
    
    public var playing:Bool = false;
    
    public var antialiasing:Bool = true;

    public var soundNames:Array<String> = ['3', '2', '1', 'go'];
    public var spriteNames:Array<String> = [null, 'ready', 'set', 'go'];

    var sprites:Array<FlxSprite> = [];
    var sounds:Array<FlxSound> = [];
    
    var tweenMgr:FlxTweenManager = new FlxTweenManager();
    var timerMgr:FlxTimerManager = new FlxTimerManager();

    var callback:(Int) -> Void;
    var timer:FlxTimer;
    
    public function new()
    {
        super(0);
        
        add(timerMgr);
        add(tweenMgr);
    }
    
    // LIKE. LIKE THE SONG. LIKE THE FHUDFISONG FRMO OTHE OMOD.
	
	// what song..???
    public function prepare()
    {
        cache();
		
		for (i in 0...beatLength) sprites.push(null);

        for (soundName in soundNames) {
            var sound:FlxSound = FlxG.sound.create(Paths.sound('countdown/$type/$soundName')).setup(0.6, 0, false);
            sounds.push(sound);
        }
        
        for (i => spriteName in spriteNames) {
            if (spriteName != null) {
                var sprite:FlxSprite = new FlxSprite(0, 0, Paths.image('ui/countdown/$type/$spriteName'));
                sprite.setGraphicSize(Std.int(sprite.width * scale));
                sprite.updateHitbox();
                sprite.scrollFactor.set();
                sprite.screenCenter();
                sprite.antialiasing = antialiasing;
                sprite.alpha = 0;
                sprites[i] = sprite;
				trace(sprite);
                add(sprite);
            }
        }
    }
    
    public function start(callback:(Int) -> Void)
    {        
        this.callback = callback;
        
        timer = new FlxTimer(timerMgr).start(Conductor.crochet / 1000, timerCallback, beatLength + 1);
        playing = true;
    }
    
    var counter:Int = 0;
    
    function timerCallback(tmr)
    {      
        final sprite = sprites[counter];
        final sound = sounds[counter];
                   
        if (callback != null)
            callback(counter);
        
        if (sprite != null) {            
            sprite.alpha = 1;
            tweenMgr.tween(sprite, {alpha: 0}, timer.time, {ease: FlxEase.cubeInOut});
        }
                
        if (sound != null) {
            sounds[counter].play();
        }
        
        counter++;
        
        if (timer.loopsLeft <= 0)
            playing = false;
    }
    
    // so it doesnt keep goingg when the games paused lol
    public function setActive(set:Bool):Void
    {
        tweenMgr.active = timerMgr.active = set;
    }
    
    //yea 
    public function cache():Void
    {
		for (sprite in spriteNames) {
            if (sprite == null) continue;
			Paths.image('ui/countdown/$type/$sprite');
        }
		
        for (sound in soundNames) {
            if (sound == null) continue;
			Paths.sound('countdown/$type/$sound');
        }
    }
    
}