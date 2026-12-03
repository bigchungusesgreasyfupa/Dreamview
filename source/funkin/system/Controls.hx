package funkin.system;

import flixel.input.keyboard.FlxKeyList;
import flixel.util.typeLimit.OneOfTwo;

/** holds the current save's controls. **/

class Controls
{
    static final defaultControls = [
        "left" => ["A", "left"],
        "down" => ["S", "down"],
        "up" => ["W", "up"],
        "right" => ["D", "right"],
        
        "reset" => ["R"],
        
        "debug_menu" => ["7"], // used on the main menu lol
        
        "debug_chart" => ["7"],
        "debug_character" => ["8"],

        "accept" => ["space", "enter"],
        "back" => ["escape", "backspace"],
        
        "pause" => ["enter"]
    ];
    
    public static var controls:Map<String, Array<String>>;
    
    /** resets controls to the default keybinds. **/
    public static function resetControls():Void
    {
        controls = defaultControls;
    }
    
    /** checks if a key is currently pressed. **/
    public static function pressed(key:String, ?real:Bool = false):Bool
    {
        return _handlePress(PressState.PRESSED, key, real);
    }
    
    /** checks if a key was just pressed. **/
    public static function justPressed(key:String, ?real:Bool = false):Bool
    {
        return _handlePress(PressState.JUST_PRESSED, key, real);
    }
    
    /** checks if a key was just released. **/
    public static function justReleased(key:String, ?real:Bool = false):Bool
    {
        return _handlePress(PressState.JUST_RELEASED, key, real);
    }
    
    /** internal function for handling key presses. **/
    private static function _handlePress(state:String, key:String, ?real:Bool):Bool
    {
        final pressThingy:FlxKeyList = Reflect.field(FlxG.keys, state);        
        
        if (real) {
            if (Reflect.hasField(pressThingy, key.toUpperCase())) {
                return Reflect.getProperty(pressThingy, key.toUpperCase());
            }
        } else {
            for (keybind in controls.get(key.toLowerCase())) {
                if (Reflect.hasField(pressThingy, keybind.toUpperCase())) {
                    if (Reflect.getProperty(pressThingy, keybind.toUpperCase())) {
                        return true;
                    }
                }
            }
        }

        return false;
    }
}

enum abstract PressState(String) to String from String
{
	var PRESSED = "pressed";
    var JUST_PRESSED = "justPressed";
    var JUST_RELEASED = "justReleased";
}