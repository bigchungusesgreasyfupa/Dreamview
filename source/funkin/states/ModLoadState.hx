package funkin.states;

import sys.io.File;
import sys.FileSystem;
import haxe.io.Path;
import polymod.Polymod;
import flixel.FlxG;

using StringTools;

class ModLoadState extends FlxState
{
	override public function create():Void
	{
		// fun little mod section
		var listPath:String = Path.directory(Sys.programPath()) + "/mods/modList.txt";
		trace(listPath);
		if (FileSystem.exists(listPath))
		{
			var listText:String = File.getContent(listPath);
			trace(listText);
			var enabledDirs:Array<String> = listText.trim().split('\n');
			
			Polymod.init({modRoot: "./mods/", assetPrefix: "./assets/", dirs: enabledDirs, useScriptedClasses: true});
			trace("initialized mods");
			
			//trace(Polymod.getLoadedModDirs());
		}
		else
		{
			trace("couldnt find modList, moving on!");
		}
		FlxG.switchState(()->new TitleState());
		// fun little end of mod section
	}
}