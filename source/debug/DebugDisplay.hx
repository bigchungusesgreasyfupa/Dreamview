package debug;

import haxe.Timer;
import openfl.events.Event;
import openfl.text.TextField;
import openfl.text.TextFormat;
import openfl.system.System;
#if gl_stats
import openfl.display._internal.stats.Context3DStats;
import openfl.display._internal.stats.DrawCallContext;
#end
#if flash
import openfl.Lib;
#end

// displays debug information, such as framerate and memory.
// for right now this is literally a copy-paste of the openfl fps counter lol

#if !openfl_debug
@:fileXml('tags="haxe,release"')
@:noDebug
#end
class DebugDisplay extends TextField
{
	/**
		The current frame rate, expressed using frames-per-second
	**/
	public var currentFPS(default, null):Int;
	public var mem(default, null):Float;
	public var memPeak(default, null):Float;

	@:noCompletion private var cacheCount:Int;
	@:noCompletion private var currentTime:Float;
	@:noCompletion private var times:Array<Float>;
	@:noCompletion private var lastText:String = null;

	public function new(x:Float = 10, y:Float = 10, color:Int = 0x000000)
	{
		super();

		this.x = x;
		this.y = y;

		currentFPS = 0;
		mem = 0.0;
		memPeak = 0.0;
		selectable = false;
		mouseEnabled = false;
		defaultTextFormat = new TextFormat("_sans", 12, color);
		text = "FPS: \nMEM: ";

		cacheCount = 0;
		currentTime = 0;
		times = [];

		#if flash
		addEventListener(Event.ENTER_FRAME, function(e)
		{
			var time = Lib.getTimer();
			__enterFrame(time - currentTime);
		});
		#end
	}

	// Event Handlers
	@:noCompletion
	private #if !flash override #end function __enterFrame(deltaTime:Float):Void
	{
		currentTime += deltaTime;
		times.push(currentTime);

		while (times[0] < currentTime - 1000)
		{
			times.shift();
		}

		var currentCount = times.length;
		currentFPS = Std.int((currentCount + cacheCount) / 2);
		
		mem = Math.round(System.totalMemoryNumber / 1024.0 / 1024.0 * 100.0)/100.0;

		if (mem > memPeak) memPeak = mem;

		if (currentCount != cacheCount /*&& visible*/) {
		var newText = "FPS: " + currentFPS + "\nMEM: " + mem + " MB\nPEAK: " + memPeak + " MB";

		#if (gl_stats && !disable_cffi && (!html5 || !canvas))
		newText += "\ntotalDC: " + Context3DStats.totalDrawCalls();
		newText += "\nstageDC: " + Context3DStats.contextDrawCalls(DrawCallContext.STAGE);
		newText += "\nstage3DDC: " + Context3DStats.contextDrawCalls(DrawCallContext.STAGE3D);
		#end

		if (newText != lastText) {
			text = newText;
			lastText = newText;
		}
	}

		cacheCount = currentCount;
	}
}
