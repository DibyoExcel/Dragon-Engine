package dge.obj.game;

import flixel.tweens.FlxTween;
import flixel.FlxSprite;

class ComboSpr extends FlxSprite
{
    var tweenAlpha:FlxTween;

    public function new(texture:String = '', anim:String = 'shit') {
        super(0, 0);
        setupRating(texture, anim);
    }

    public function setupRating(texture:String = '', anim:String = 'shit', startMult:Float = 1, scale:Float = 0.7) {
        if (texture == null || texture.length < 1) texture = 'comboAtlas';
        reset(0, 0);
        alpha = 1;
        loadAnims(texture, anim);
        initSize(scale);
        animation.play(anim, true);
        moveSetup(startMult);
    }

    override function kill() {
        removeTween();
        super.kill();
    }
    
    override function destroy() {
        removeTween();
        super.destroy();
    }
    override function reset(x, y) {
        removeTween();
        super.reset(x, y);
    }
    function removeTween() {
        if (tweenAlpha != null) {
            tweenAlpha.cancel();
            tweenAlpha = null;
        }
    }
    function loadAnims(texture:String, ?anim:String = 'shit') {
        var fr = Paths.getSparrowAtlas(texture);//are we for real?
        if (fr == null) fr = Paths.getSparrowAtlas('comboAtlas');
        frames = fr;
        animation.addByPrefix(anim, anim, 24);
    }
    function moveSetup(startMult:Float) {
        var playBackSpeed:Float = 1;
        if (PlayState.instance != null) playBackSpeed = PlayState.instance.playbackRate;
        tweenAlpha = FlxTween.tween(this, {alpha : 0}, 0.2 / playBackSpeed, {
            onComplete: function(_) {
                kill();
                tweenAlpha = null;
            },
            startDelay: Conductor.crochet * (0.002/startMult) / playBackSpeed
        });
    }
    public function initSize(scale:Float) {
        var baseW:Float = frameWidth > 0 ? frameWidth : width;
        if (!PlayState.isPixelStage)
        {
            setGraphicSize(Std.int(baseW * scale));
            antialiasing = ClientPrefs.globalAntialiasing;
        }
        else
        {
            setGraphicSize(Std.int(baseW * PlayState.daPixelZoom * 0.85 * (scale / 0.7)));
            antialiasing = false;
        }
        updateHitbox();
    }
}