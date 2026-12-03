package states;

import flixel.FlxState;
import flixel.FlxG;
import flixel.util.FlxColor;

/**
 * Minimal startup state.
 * Game systems and UI will be implemented by the project author.
 */
class BootState extends FlxState
{
    override public function create():Void
    {
        super.create();
        FlxG.camera.bgColor = FlxColor.fromRGB(16, 16, 16);
    }
}
