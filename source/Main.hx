package;

import openfl.display.Sprite;
import openfl.events.Event;
import openfl.system.System;
import flixel.FlxGame;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import states.BootState;

class Main extends Sprite
{
    var game:FlxGame;
    var debugText:FlxText;

    var frames:Int = 0;
    var timer:Float = 0;

    public function new()
    {
        super();

        game = new FlxGame(1280, 720, BootState);
        addChild(game);

        debugText = new FlxText(8, 8, 300, "", 14);
        debugText.setFormat(null, 14, FlxColor.WHITE, LEFT, FlxTextBorderStyle.OUTLINE, FlxColor.BLACK);
        debugText.scrollFactor.set();
        addChild(debugText);

        addEventListener(Event.ENTER_FRAME, updateDebug);
    }

    function updateDebug(e:Event):Void
    {
        frames++;
        timer += 1 / stage.frameRate;

        if (timer >= 0.5)
        {
            var fps = Math.round(frames / timer);
            var memory = Math.round(System.totalMemory / 1048576 * 10) / 10;

            debugText.text =
                "FPS: " + fps +
                "\nMemory: " + memory + " MB";

            frames = 0;
            timer = 0;
        }
    }
}