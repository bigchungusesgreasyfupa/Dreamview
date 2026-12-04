package;

import openfl.display.BlendMode;
import openfl.text.TextFormat;
import openfl.display.Application;
import flixel.util.FlxColor;
import flixel.FlxG;
import flixel.FlxGame;
import flixel.FlxState;
import openfl.Assets;
import openfl.Lib;
import openfl.display.Sprite;
import openfl.events.Event;

import debug.DebugDisplay;

import funkin.system.GameSettings;

#if cpp
import sys.io.File;
import sys.FileSystem;
import haxe.io.Path;
#end

#if polymod
import polymod.Polymod;
#end

using StringTools;

class Main extends Sprite
{
	var gameWidth:Int = 1280; // Width of the game in pixels (might be less / more in actual pixels depending on your zoom).
	var gameHeight:Int = 720; // Height of the game in pixels (might be less / more in actual pixels depending on your zoom).
	var initialState:Class<FlxState> = funkin.states.TitleState; // The FlxState the game starts with.
	var zoom:Float = -1; // If -1, zoom is automatically calculated to fit the window dimensions.
	var framerate:Int = 120; // How many frames per second the game should run at.
	var skipSplash:Bool = true; // Whether to skip the flixel splash screen that appears in release mode.
	var startFullscreen:Bool = false; // Whether to start the game in fullscreen on desktop targets

	public static var watermarks = true; // Whether to put Kade Engine liteartly anywhere

	// You can pretty much ignore everything from here on - your code should go in your states.

	public static function main():Void
	{

		// quick checks 

		Lib.current.addChild(new Main());
	}

	public function new()
	{
		super();

		if (stage != null)
		{
			init();
		}
		else
		{
			addEventListener(Event.ADDED_TO_STAGE, init);
		}
	}

	private function init(?E:Event):Void
	{
		if (hasEventListener(Event.ADDED_TO_STAGE))
		{
			removeEventListener(Event.ADDED_TO_STAGE, init);
		}

		setupGame();
	}

	private function setupGame():Void
	{
		var stageWidth:Int = Lib.current.stage.stageWidth;
		var stageHeight:Int = Lib.current.stage.stageHeight;

		if (zoom == -1)
		{
			var ratioX:Float = stageWidth / gameWidth;
			var ratioY:Float = stageHeight / gameHeight;
			zoom = Math.min(ratioX, ratioY);
			gameWidth = Math.ceil(stageWidth / zoom);
			gameHeight = Math.ceil(stageHeight / zoom);
		}
		
		#if polymod
		// fun little mod section
		var listPath:String = Path.directory(Sys.programPath()) + "/mods/modList.txt";
		trace(listPath);
		if (FileSystem.exists(listPath))
		{
			var listText:String = File.getContent(listPath);
			trace(listText);
			var enabledDirs:Array<String> = listText.trim().split('\n');
			
			Polymod.init({modRoot: "./mods/", dirs: enabledDirs});
			trace("initialized mods");
		}
		// fun little end of mod section
		#end

		// we do this BEFORE making an instance of FlxGame
		
		#if cpp
		// TODO: make new caching system
		game = new FlxGame(gameWidth, gameHeight, initialState, framerate, framerate, skipSplash, startFullscreen);
		#else
		game = new FlxGame(gameWidth, gameHeight, initialState, framerate, framerate, skipSplash, startFullscreen);
		#end
		addChild(game);
				
		#if !mobile
		debugDisplay = new DebugDisplay(10, 3, 0xFFFFFF);
		addChild(debugDisplay);
		toggleFPS(FlxG.save.data.fps);

		#end
	}

	var game:FlxGame;

	var debugDisplay:DebugDisplay;

	public function toggleFPS(fpsEnabled:Bool):Void {
		debugDisplay.visible = fpsEnabled;
	}

	public function changeFPSColor(color:FlxColor)
	{
		debugDisplay.textColor = color;
	}

	public function setFPSCap(cap:Float)
	{
		openfl.Lib.current.stage.frameRate = cap;
	}

	public function getFPSCap():Float
	{
		return openfl.Lib.current.stage.frameRate;
	}

	public function getFPS():Float
	{
		return debugDisplay.currentFPS;
	}
}
