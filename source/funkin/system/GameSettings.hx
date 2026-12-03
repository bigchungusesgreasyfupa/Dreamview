package funkin.system;

import flixel.input.gamepad.FlxGamepad;
import flixel.util.FlxSave;
import openfl.Lib;

/** class that holds all actual settings. **/
class Settings
{
    public function new() {}
    
    public var newInput:Bool = true;
    public var downscroll:Bool = false;
    public var dfjk:Bool = false;
    public var accuracyDisplay:Bool = true;
    public var offset:Float = 0;
    public var songPosition:Bool = false;
    public var fps:Bool = false;
    public var changedHit:Bool = false;
    public var changedHitX:Float = -1;
    public var changedHitY:Float = -1;
    public var fpsRain:Bool = false;
    public var fpsCap:Float = 120;
    public var scrollSpeed:Float = 1;
    public var npsDisplay:Bool = false;
    public var frames:Int = 10;
    public var accuracyMod:Float = 1;
    public var watermark:Bool = true;
    public var ghost:Bool = true;
    public var distractions:Bool = true;
    public var flashing:Bool = true;
    public var resetButton:Bool = false;
    public var botplay:Bool = false;
    public var cpuStrums:Bool = false;
    public var strumline:Int = 0;
    public var cameraZoom:Bool = true;
    public var scoreScreen:Bool = true;
    public var inputShow:Bool = false;
    public var optimize:Bool = false;
}

/** class that holds the current save's settings and shit. **/
class GameSettings
{
    // current settings
    public static var settings:Settings;
    
    // initializes save
    public static function initSave():Void
    {
        settings = new Settings();
        
        bindSave("Settings");
        
        loadSettings();
        
        var gamepad:FlxGamepad = FlxG.gamepads.lastActive;
		KeyBinds.gamepad = gamepad != null;

		Conductor.recalculateTimings();
		PlayerSettings.player1.controls.loadKeyBinds();
		KeyBinds.keyCheck();

		Main.watermarks = settings.watermark;

		(cast (Lib.current.getChildAt(0), Main)).setFPSCap(settings.fpsCap);

    }
    
    // binds save with a suffix
    public static function bindSave(?suffix:String = ""):Void
    {
        trace("binding save");
        
        FlxG.save.bind('dreamview${suffix != "" ? '-$suffix' : ""}', "greasyfupa");
    }

    
    // saves current settings to save data
    public static function saveSettings():Void
    {
        trace("saving settings");
        for (entry in Reflect.fields(settings))
        {
            final setting = Reflect.field(settings, entry);
            
            Reflect.setField(FlxG.save.data, entry, setting);
        }
        
        FlxG.save.flush();
    }
    
    // load settings from save data
    public static function loadSettings():Void
    {
        trace("loading settings");
        
        for (entry in Reflect.fields(FlxG.save.data))
        {
            final setting = Reflect.field(FlxG.save.data, entry);
            
            if (Reflect.hasField(settings, entry)) {
                Reflect.setField(settings, entry, setting);
            }
        }
    }
}