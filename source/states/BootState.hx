package states;

import flixel.FlxState;
import flixel.FlxG;
import flixel.util.FlxColor;
import flixel.FlxSprite;m
import openfl.utils.Assets;
import openfl.utils.AssetType;


class BootState extends FlxState
{
var assets:Array<String> = [];
var index:Int = 0;
var barf:FlxSprite;

override public function create():Void
{
super.create();
FlxG.camera.bgColor =FlxColor.BLACK;

assets = Assets.list(AssetType.IMAGE);
var barBg = new FlxSprite().makeGraphic(600, 30, FlxColor.fromRGB(40, 40, 40));
        barBg.screenCenter();
        add(barBg);

barf = new FlxSprite(barBg.x, barBg.y).makeGraphic(600, 30, FlxColor.fromRGB(0, 100, 0));
barf.origin.set(0,0);
add(barf);
}

override public function update(elapsed:Float):Void
{
super.update(elapsed);

if (index < assets.length)
{
FlxG.bitmap.add(assets[index]);
      index++;
      barf.scale.x = index / assets.length;
}
else
{
FlxG.switchState(new MenuState());
   }
  }
}