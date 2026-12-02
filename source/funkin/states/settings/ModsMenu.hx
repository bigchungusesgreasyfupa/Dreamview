package funkin.states.settings;

import flixel.FlxSprite;
import flixel.FlxG;
import flixel.util.FlxColor;
import funkin.system.Controls.Control;
import flixel.input.gamepad.FlxGamepad;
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
		
		if (controls.BACK)
        {
            FlxG.mouse.visible = false;
            FlxG.sound.play(Paths.sound('cancelMenu'));
			FlxG.switchState(()->new OptionsMenu());
        }
		
		var gamepad:FlxGamepad = FlxG.gamepads.lastActive;

		var upP = controls.UP_P;
		var downP = controls.DOWN_P;
		var leftP = controls.LEFT_P;
		var rightP = controls.RIGHT_P;
		var accepted = controls.ACCEPT;
		var oldOffset:Float = 0;

		if (gamepad != null && KeyBinds.gamepad)
		{
			upP = gamepad.justPressed.DPAD_UP;
			downP = gamepad.justPressed.DPAD_DOWN;
			leftP = gamepad.justPressed.DPAD_LEFT;
			rightP = gamepad.justPressed.DPAD_RIGHT;
		}
		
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