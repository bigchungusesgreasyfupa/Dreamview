package funkin.states.settings;

import flixel.FlxSprite;
import flixel.FlxG;
import flixel.math.FlxMath;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import flixel.group.FlxGroup.FlxTypedGroup;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import sys.io.File;
import sys.FileSystem;
import haxe.io.Path;
import polymod.Polymod;

using StringTools;

class ModsMenu extends MusicBeatState
{	
	var grpMenuShit:FlxTypedGroup<Alphabet>;
	
	var menuItems:Array<String> = [];
	var enabled:Array<String> = [];
	var curSelected:Int = 0;
	
	var modScan:Array<ModMetadata> = [];
	var listPath:String = Path.directory(Sys.programPath()) + "/mods/modList.txt";
	
	public static var versionShit:FlxText;
	var blackBorder:FlxSprite;
	var currentDescription:String = "";
	
	override function create()
	{
		super.create();
		var menuBG:FlxSprite = new FlxSprite().loadGraphic(Paths.image("menuDesat"));

		menuBG.color = 0xFF4CAF50;
		menuBG.setGraphicSize(Std.int(menuBG.width * 1.1));
		menuBG.updateHitbox();
		menuBG.screenCenter();
		menuBG.antialiasing = true;
		add(menuBG);
		
		grpMenuShit = new FlxTypedGroup<Alphabet>();
		add(grpMenuShit);

		trace(listPath);
		if (FileSystem.exists(listPath))
		{
			var listText:String = File.getContent(listPath);
			enabled = listText.trim().split('\n');
		}
		
		versionShit = new FlxText(5, FlxG.height + 40, 0, "Description - " + currentDescription, 12);
		versionShit.scrollFactor.set();
		versionShit.setFormat(Paths.font("vcr.ttf"), 16, FlxColor.WHITE, LEFT, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
		
		blackBorder = new FlxSprite(-30,FlxG.height + 40).makeGraphic((Std.int(FlxG.width*2)),Std.int(versionShit.height + 600),FlxColor.BLACK);
		blackBorder.alpha = 0.5;

		add(blackBorder);

		add(versionShit);

		FlxTween.tween(versionShit,{y: FlxG.height - 18},2,{ease: FlxEase.elasticInOut});
		FlxTween.tween(blackBorder,{y: FlxG.height - 18},2, {ease: FlxEase.elasticInOut});
		
		reloadMods();
		changeSelection(0, false);
		confirmMods(false);
	}
	
	override function update(elapsed:Float)
	{
		super.update(elapsed);
		
		if (Controls.justPressed("back"))
        {
            FlxG.mouse.visible = false;
            FlxG.sound.play(Paths.sound('cancelMenu'));
			FlxG.switchState(()->new OptionsMenu());
        }
		
		var upP = Controls.justPressed("up");
		var downP = Controls.justPressed("down");
		var leftP = Controls.justPressed("left");
		var rightP = Controls.justPressed("right");
		var accepted = Controls.justPressed("accept");
		var oldOffset:Float = 0;
		
		if (upP)
		{
			changeSelection(-1);
   
		}else if (downP)
		{
			changeSelection(1);
		}
		if (accepted)
		{
			if (!enabled.contains(menuItems[curSelected]))
			{
				enabled.push(menuItems[curSelected]);
				Polymod.loadMod(menuItems[curSelected]);
			}
			else
			{
				enabled.remove(menuItems[curSelected]);
				Polymod.unloadMod(menuItems[curSelected]);
			}
			confirmMods();
		}
	}
	
	function reloadMods()
	{
		grpMenuShit.clear();
		menuItems = [];
		modScan = Polymod.scan({modRoot: "./mods/"});
		trace("mod scan: " + modScan);
		for (i in 0...modScan.length)
		{
			menuItems.push(modScan[i].dirName);
		}
		for (i in 0...menuItems.length)
		{
			var modText:Alphabet = new Alphabet(0, (70 * i) + 30, menuItems[i], true, false);
			modText.isMenuItem = true;
			modText.targetY = i;
			grpMenuShit.add(modText);
		}
	}
	
	function changeSelection(change:Int = 0, sound:Bool = true):Void
	{
		if (sound) FlxG.sound.play(Paths.sound("scrollMenu"), 0.4);
		curSelected += change;

		if (curSelected < 0)
			curSelected = menuItems.length - 1;
		if (curSelected >= menuItems.length)
			curSelected = 0;

		var bullShit:Int = 0;

		for (item in grpMenuShit.members)
		{
			item.targetY = bullShit - curSelected;
			bullShit++;

			item.alpha = 0.6;
			// item.setGraphicSize(Std.int(item.width * 0.8));

			if (item.targetY == 0)
			{
				item.alpha = 1;
				// item.setGraphicSize(Std.int(item.width));
			}
		}
		
		currentDescription = modScan[curSelected].description;
		versionShit.text = "Description - " + currentDescription;
	}
	
	function confirmMods(sound:Bool = true):Void
	{
		if (sound) FlxG.sound.play(Paths.sound("confirmMenu"), 0.4);
		for (i in 0...menuItems.length)
		{
			if (enabled.contains(menuItems[i]))
			{
				grpMenuShit.members[i].color = FlxColor.LIME;
			}
			else
			{
				grpMenuShit.members[i].color = FlxColor.WHITE;
			}
		}
		enabled.remove("");
		var listText = enabled.join('\n');
		trace(listText);
		File.saveContent(listPath, listText);
	}
}