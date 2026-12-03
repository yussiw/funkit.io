package states;

import flixel.FlxG;
import flixel.FlxState;
import flixel.text.FlxText;
import flixel.text.FlxTextAlign;
import flixel.util.FlxColor;

class BootState extends FlxState
{
    override public function create():Void
    {
        super.create();

        FlxG.camera.bgColor = FlxColor.fromRGB(16, 16, 16);

        var title = new FlxText(0, 0, FlxG.width, "funkit.io", 48);
        title.setFormat(null, 48, FlxColor.WHITE, FlxTextAlign.CENTER);
        title.screenCenter();

        add(title);
    }
}
