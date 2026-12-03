package funkin.states.settings;

import flixel.FlxSprite;
import flixel.FlxG;
import flixel.util.FlxColor;
import flixel.group.FlxGroup.FlxTypedGroup;
import sys.FileSystem;
import polymod.Polymod;

class ModsMenu extends MusicBeatState
{	
	var grpMenuShit:FlxTypedGroup<Alphabet>;
	
	var menuItems:Array<String> = [];
	var enabled:Array<Bool> = [];
	var curSelected:Int = 0;
	
	var modScan = [];
	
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
		
		reloadMods();
		
		changeSelection();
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
	}
	
	function reloadMods()
	{
		grpMenuShit.clear();
		menuItems.resize(0);
		modScan = Polymod.scan();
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
	
	function changeSelection(change:Int = 0):Void
	{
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
	}
}