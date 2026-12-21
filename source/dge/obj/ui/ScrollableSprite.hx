package dge.obj.ui;

import flixel.math.FlxMath;
import flixel.math.FlxPoint;
import flixel.FlxSprite;

class ScrollableSprite extends FlxSprite {
    public var changeX:Bool = true;
    public var changeY:Bool = true;

    public var targetX:Int = 0;
    public var targetY:Int = 0;

    public var distancePerItem:FlxPoint;
    public var startPosition:FlxPoint;

    public function new(x:Float, y:Float, disX:Float, disY:Float) {
        super(x, y);
        startPosition = new FlxPoint(x, y);
        distancePerItem = new FlxPoint(disX, disY);
    }

    override function update(elapsed:Float) {
        var lerpVal:Float = CoolUtil.boundTo(elapsed * 9.6, 0, 1);
        if (changeX) x = FlxMath.lerp(x, startPosition.x + (targetX * distancePerItem.x), lerpVal);
        if (changeY) y = FlxMath.lerp(y, startPosition.y + (targetY * distancePerItem.y), lerpVal);
        super.update(elapsed);
    }
    public function snapToPosition() {
        if (changeX) x = startPosition.x + (targetX * distancePerItem.x);
        if (changeY) y = startPosition.y + (targetY * distancePerItem.y);
    }
}