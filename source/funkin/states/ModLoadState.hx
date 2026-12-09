package funkin.states;

import sys.io.File;
import sys.FileSystem;
import haxe.io.Path;
import polymod.Polymod;
import flixel.FlxG;
import flixel.FlxState;

import lime.utils.Log;

using StringTools;

class ModLoadState extends FlxState
{
	override public function create():Void
	{
		Log.level = 5;
		var enabledDirs:Array<String> = [];
		var rules = polymod.format.ParseRules.getDefault();
		//rules.addType("hx", polymod.format.ParseRules.TextFileFormat.SCRIPT);
		// fun little mod section
		var listPath:String = Path.directory(Sys.programPath()) + "/mods/modList.txt";
		trace(listPath);
		if (FileSystem.exists(listPath))
		{
			var listText:String = File.getContent(listPath);
			trace(listText);
			enabledDirs = listText.trim().split('\n');
		}
		else
		{
			trace("couldnt find modList, moving on!");
		}
		Polymod.init(
			{modRoot: "mods",
			dirs: enabledDirs,
			framework: OPENFL,
			useScriptedClasses: true,
			parseRules: rules,
			errorCallback: function(error:polymod.Polymod.PolymodError)
			{
				trace('[POLYMOD ${error.severity}] (${error.code}): ${error.message}');
			},
			frameworkParams: {
				assetLibraryPaths: [
				'data' => 'data',
				'images' => 'images',
				'music' => 'music',
				'sounds' => 'sounds',
				'songs' => 'songs',
				'videos' => 'videos',
				'tutorial' => 'tutorial',
				'week1' => 'week1',
				'week2' => 'week2',
				'week3' => 'week3',
				'week4' => 'week4',
				'week5' => 'week5',
				'week6' => 'week6'
				],
				coreAssetRedirect: "assets"
			}
		});
		//trace("initialized mods");

		//trace(Polymod.getLoadedModDirs());
		FlxG.switchState(()->new TitleState());
		// fun little end of mod section
	}
}