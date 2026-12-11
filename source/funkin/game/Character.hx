package funkin.game;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.animation.FlxBaseAnimation;
import flixel.graphics.frames.FlxAtlasFrames;
import openfl.utils.Assets;
import polymod.Polymod;
import polymod.Polymod.PolymodErrorType;

using StringTools;

class Character extends FlxSprite
{
	public var animOffsets:Map<String, Array<Dynamic>>;
	public var debugMode:Bool = false;

	public var isPlayer:Bool = false;
	public var stunned:Bool = false;
	public var curCharacter:String = 'bf';

	public var holdTimer:Float = 0;
	var danced:Bool = false;
	
	public var tex:FlxAtlasFrames;
	
	var _polymod_scripts:polymod.hscript.HScriptable.ScriptRunner;
	var script:polymod.hscript.HScriptable.Script;

	public function new(x:Float, y:Float, ?character:String = "bf")
	{
		trace('initializing character $character'+'...');
		super(x, y);
		
		animOffsets = new Map<String, Array<Dynamic>>();
		curCharacter = character;
		
		//var cData = ScriptableCharacter.scriptInit(CoolUtil.formatClassName(character), 400, 130, character);
		//animation = cData.animation;
		
		if (animation.getAnimationList().length == 0 || animation.getAnimationList() == null)
		{
			trace("hyhr");
			tex = Paths.getSparrowAtlas('characters/BOYFRIEND');
			frames = tex;

			trace(tex.frames.length);

			animation.addByPrefix('idle', 'BF idle dance', 24, false);
			animation.addByPrefix('singUP', 'BF NOTE UP0', 24, false);
			animation.addByPrefix('singLEFT', 'BF NOTE LEFT0', 24, false);
			animation.addByPrefix('singRIGHT', 'BF NOTE RIGHT0', 24, false);
			animation.addByPrefix('singDOWN', 'BF NOTE DOWN0', 24, false);
			animation.addByPrefix('singUPmiss', 'BF NOTE UP MISS', 24, false);
			animation.addByPrefix('singLEFTmiss', 'BF NOTE LEFT MISS', 24, false);
			animation.addByPrefix('singRIGHTmiss', 'BF NOTE RIGHT MISS', 24, false);
			animation.addByPrefix('singDOWNmiss', 'BF NOTE DOWN MISS', 24, false);
			animation.addByPrefix('hey', 'BF HEY', 24, false);

			animation.addByPrefix('firstDeath', "BF dies", 24, false);
			animation.addByPrefix('deathLoop', "BF Dead Loop", 24, true);
			animation.addByPrefix('deathConfirm', "BF Dead confirm", 24, false);

			animation.addByPrefix('scared', 'BF idle shaking', 24);

			addOffset('idle', -5);
			addOffset("singUP", -29, 27);
			addOffset("singRIGHT", -38, -7);
			addOffset("singLEFT", 12, -6);
			addOffset("singDOWN", -10, -50);
			addOffset("singUPmiss", -29, 27);
			addOffset("singRIGHTmiss", -30, 21);
			addOffset("singLEFTmiss", 12, 24);
			addOffset("singDOWNmiss", -11, -19);
			addOffset("hey", 7, 4);
			addOffset('firstDeath', 37, 11);
			addOffset('deathLoop', 37, 5);
			addOffset('deathConfirm', 37, 69);
			addOffset('scared', -4);
			trace("fallback should be added?");
		}
		
		antialiasing = true;
		
		trace("before danc");
		dance();
		trace("after danc");

		if (isPlayer)
		{
			trace("ispla");
			flipX = !flipX;

			// Doesn't flip for BF, since his are already in the right place???
			if (!curCharacter.startsWith('bf'))
			{
				// var animArray
				var oldRight = animation.getByName('singRIGHT').frames;
				animation.getByName('singRIGHT').frames = animation.getByName('singLEFT').frames;
				animation.getByName('singLEFT').frames = oldRight;

				// IF THEY HAVE MISS ANIMATIONS??
				if (animation.getByName('singRIGHTmiss') != null)
				{
					var oldMiss = animation.getByName('singRIGHTmiss').frames;
					animation.getByName('singRIGHTmiss').frames = animation.getByName('singLEFTmiss').frames;
					animation.getByName('singLEFTmiss').frames = oldMiss;
				}
			}
		}
		trace("after new");
	}

	/*@:hscript({
		context: [this, playAnim, dance]
	})*/
	override function update(elapsed:Float)
	{
		if (!isPlayer)
		{
			if (animation.curAnim.name.startsWith('sing'))
			{
				holdTimer += elapsed;
			}

			var dadVar:Float = 4;

			if (curCharacter == 'dad')
				dadVar = 6.1;
			if (holdTimer >= Conductor.stepCrochet * dadVar * 0.001)
			{
				trace('dance');
				dance();
				holdTimer = 0;
			}
		}
		else if (isPlayer)
		{
			if (!debugMode)
			{
				if (animation.curAnim.name.startsWith('sing'))
				{
					holdTimer += elapsed;
				}
				else
					holdTimer = 0;

				if (animation.curAnim.name.endsWith('miss') && animation.curAnim.finished && !debugMode)
				{
					playAnim('idle', true, false, 10);
				}

				if (animation.curAnim.name == 'firstDeath' && animation.curAnim.finished)
				{
					playAnim('deathLoop');
				}
			}
		}

		super.update(elapsed);
	}

	/**
	 * FOR GF DANCING SHIT
	 */
	@:hscript
	public function dance()
	{
		if (!debugMode)
		{
			switch (curCharacter)
			{
				case 'gf-christmas':
					if (!animation.curAnim.name.startsWith('hair'))
					{
						danced = !danced;

						if (danced)
							playAnim('danceRight');
						else
							playAnim('danceLeft');
					}

				case 'gf-car':
					if (!animation.curAnim.name.startsWith('hair'))
					{
						danced = !danced;

						if (danced)
							playAnim('danceRight');
						else
							playAnim('danceLeft');
					}
				case 'gf-pixel':
					if (!animation.curAnim.name.startsWith('hair'))
					{
						danced = !danced;

						if (danced)
							playAnim('danceRight');
						else
							playAnim('danceLeft');
					}

				case 'spooky':
					danced = !danced;

					if (danced)
						playAnim('danceRight');
					else
						playAnim('danceLeft');
				default:
					playAnim('idle');
			}
		}
	}
	
	public function playAnim(AnimName:String, Force:Bool = false, Reversed:Bool = false, Frame:Int = 0)
	{
		animation.play(AnimName, Force, Reversed, Frame);

		var daOffset = animOffsets.get(AnimName);
		if (animOffsets.exists(AnimName))
		{
			offset.set(daOffset[0], daOffset[1]);
		}
		else
			offset.set(0, 0);

		if (curCharacter == 'gf')
		{
			if (AnimName == 'singLEFT')
			{
				danced = true;
			}
			else if (AnimName == 'singRIGHT')
			{
				danced = false;
			}

			if (AnimName == 'singUP' || AnimName == 'singDOWN')
			{
				danced = !danced;
			}
		}
	}

	public function addOffset(name:String, x:Float = 0, y:Float = 0)
	{
		animOffsets[name] = [x, y];
	}
}