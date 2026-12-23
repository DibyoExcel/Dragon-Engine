package dge.backend;

import flixel.util.FlxColor;
import flixel.input.keyboard.FlxKey;
import dge.input.device.KeyboardControls;
import flixel.input.gamepad.FlxGamepadInputID;
import dge.input.device.GamepadControls;

//extra keys
class EKUtil {
    public static var colArray(default, set):Array<String> = ['purple', 'blue', 'green', 'red', 'space', 'yellow', 'purplealt', 'redalt', 'bluealt', 'purple2', 'blue2', 'green2', 'red2', 'space2', 'yellow2', 'purplealt2', 'redalt2', 'bluealt2', 'plus'];//for color notes
    public static var direction:Array<String> = ['left', 'down', 'up', 'right', 'space', 'leftalt', 'downalt', 'upalt', 'rightalt', 'left2', 'down2', 'up2', 'right2', 'space2', 'leftalt2', 'downalt2', 'upalt2', 'rightalt2', 'plus'];//for direection xml
    //all anim index as name
    public static final L:Int = 0;
    public static final D:Int = 1;
    public static final U:Int = 2;
    public static final R:Int = 3;
    public static final C:Int = 4;
    public static final LA:Int = 5;
    public static final DA:Int = 6;
    public static final UA:Int = 7;
    public static final RA:Int = 8;
    public static final L2:Int = 9;
    public static final D2:Int = 10;
    public static final U2:Int = 11;
    public static final R2:Int = 12;
    public static final C2:Int = 13;
    public static final LA2:Int = 14;
    public static final DA2:Int = 15;
    public static final UA2:Int = 16;
    public static final RA2:Int = 17;
    public static final P:Int = 18;
    public static var noteAnimIndex:Array<Array<Int>> = [
        [C],//1
        [L, R],//2
        [L, C, R],//3
        [L, D, U, R],//4
        [L, D, C, U, R],//5
        [L, U, R, LA, D, RA],//6
        [L, U, R, C, LA, D, RA],//7
        [L, D, U, R, LA, DA, UA, RA],//8
        [L, D, U, R, C, LA, DA, UA, RA],//9
        [L, D, C, U, R, LA, DA, C2, UA, RA],//10
        [L, D, C, U, R, P, LA, DA, C2, UA, RA],//11
        [L, U, R, LA, D, RA, L2, U2, R2, LA2, D2, RA2],//12
        [L, U, R, LA, D, RA, P, L2, U2, R2, LA2, D2, RA2],//13
        [L, U, R, C, LA, D, RA, L2, U2, R2, C2, LA2, D2, RA2],//14
        [L, U, R, C, LA, D, RA, P, L2, U2, R2, C2, LA2, D2, RA2],//15
        [L, D, U, R, LA, DA, UA, RA, L2, D2, U2, R2, LA2, DA2, UA2, RA2],//16
        [L, D, U, R, LA, DA, UA, RA, P, L2, D2, U2, R2, LA2, DA2, UA2, RA2],//17
        [L, D, U, R, C, LA, DA, UA, RA, L2, D2, U2, R2, C2, LA2, DA2, UA2, RA2],//18
        [L, D, U, R, C, LA, DA, UA, RA, P, L2, D2, U2, R2, C2, LA2, DA2, UA2, RA2]//19
    ];
    //short name anim
    public static final SL:String = 'singLEFT';
    public static final SD:String = 'singDOWN';
    public static final SU:String = 'singUP';
    public static final SR:String = 'singRIGHT';
    public static var animIndex:Array<Array<String>> = [
        [SL],
        [SL, SR],
        [SL, SU, SR],
        [SL, SD, SU, SR],
        [SL, SD, SU, SU, SR],
        [SL, SU, SR, SL, SD, SR],
        [SL, SU, SR, SU, SL, SD, SR],
        [SL, SD, SU, SR, SL, SD, SU, SR],
        [SL, SD, SU, SR, SU, SL, SD, SU, SR],
        [SL, SD, SU, SU, SR, SL, SD, SU, SU, SR],
        [SL, SD, SU, SU, SR, SU, SL, SD, SU, SU, SR],//11
        [SL, SU, SR, SL, SD, SR, SL, SU, SR, SL, SD, SR],//12
        [SL, SU, SR, SL, SD, SR, SU, SL, SU, SR, SL, SD, SR],//13
        [SL, SU, SR, SU, SL, SD, SR, SL, SU, SR, SU, SL, SD, SR],//14
        [SL, SU, SR, SU, SL, SD, SR, SU, SL, SU, SR, SU, SL, SD, SR],//15
        [SL, SD, SU, SR, SL, SD, SU, SR, SL, SD, SU, SR, SL, SD, SU, SR],//16
        [SL, SD, SU, SR, SL, SD, SU, SR, SU, SL, SD, SU, SR, SL, SD, SU, SR],//17
        [SL, SD, SU, SR, SU, SL, SD, SU, SR, SL, SD, SU, SR, SU, SL, SD, SU, SR],//18
        [SL, SD, SU, SR, SU, SL, SD, SU, SR, SU, SL, SD, SU, SR, SU, SL, SD, SU, SR],//19
    ];
    public static final KL:String = 'left';
    public static final KD:String = 'down';
    public static final KU:String = 'up';
    public static final KR:String = 'right';
    public static final KS:String = 'space';
    public static final KLA:String = 'left2';
    public static final KDA:String = 'down2';
    public static final KUA:String = 'up2';
    public static final KRA:String = 'right2';
    public static final KL2:String = 'left_2';
    public static final KD2:String = 'down_2';
    public static final KU2:String = 'up_2';
    public static final KR2:String = 'right_2';
    public static final KS2:String = 'space_2';
    public static final KLA2:String = 'left2_2';
    public static final KDA2:String = 'down2_2';
    public static final KUA2:String = 'up2_2';
    public static final KRA2:String = 'right2_2';
    public static final KP:String = 'plus';
    //mountain?
    public static var controlMap:Array<Array<String>> = [
        makecontrol(1, [KS]),
        makecontrol(2, [KL, KR]),
        makecontrol(3, [KL, KS, KR]),
        makecontrol(4, [KL, KD, KU, KR]),
        makecontrol(5, [KL, KD, KS, KU, KR]),
        makecontrol(6, [KL, KU, KR, KLA, KD, KRA]),
        makecontrol(7, [KL, KU, KR, KS, KLA, KD, KRA]),
        makecontrol(8, [KL, KD, KU, KR, KLA, KDA, KUA, KRA]),
        makecontrol(9, [KL, KD, KU, KR, KS, KLA, KDA, KUA, KRA]),
        makecontrol(10, [KL, KD, KS, KU, KR, KLA, KDA, KS2, KUA, KRA]),
        makecontrol(11, [KL, KD, KS, KU, KR, KP, KLA, KDA, KS2, KUA, KRA]),
        makecontrol(12, [KL, KU, KR, KLA, KD, KRA, KL2, KU2, KR2, KLA2, KD2, KRA2]),
        makecontrol(13, [KL, KU, KR, KLA, KD, KRA, KP, KL2, KU2, KR2, KLA2, KD2, KRA2]),
        makecontrol(14, [KL, KU, KR, KS, KLA, KD, KRA, KL2, KU2, KR2, KS2, KLA2, KD2, KRA2]),
        makecontrol(15, [KL, KU, KR, KS, KLA, KD, KRA, KP, KL2, KU2, KR2, KS2, KLA2, KD2, KRA2]),
        makecontrol(16, [KL, KD, KU, KR, KLA, KDA, KUA, KRA, KL2, KD2, KU2, KR2, KLA2, KDA2, KUA2, KRA2]),
        makecontrol(17, [KL, KD, KU, KR, KLA, KDA, KUA, KRA, KP, KL2, KD2, KU2, KR2, KLA2, KDA2, KUA2, KRA2]),
        makecontrol(18, [KL, KD, KU, KR, KS, KLA, KDA, KUA, KRA, KL2, KD2, KU2, KR2, KS2, KLA2, KDA2, KUA2, KRA2]),
        makecontrol(19, [KL, KD, KU, KR, KS, KLA, KDA, KUA, KRA, KP, KL2, KD2, KU2, KR2, KS2, KLA2, KDA2, KUA2, KRA2])
    ];
    public static final COL_PURPLE:FlxColor = 0xFFFF00FF;
    public static final COL_BLUE:FlxColor = 0xFF00FFFF;
    public static final COL_GREEN:FlxColor = 0xFF00FF00;
    public static final COL_RED:FlxColor = 0xFFFF0000;
    public static final COL_SPACE:FlxColor = 0xFFCCCCCC;
    public static final COL_YELLOW:FlxColor = 0xFFFFFF00;
    public static final COL_PURPLEA:FlxColor = 0xFF8000FF;
    public static final COL_BLUEA:FlxColor = 0xFF0000FF;
    public static final COL_PLUS:FlxColor = 0xFF00FF80;
    public static var keyPressColor:Array<Array<FlxColor>> = [
        [COL_SPACE],
        [COL_PURPLE, COL_RED],
        [COL_PURPLE, COL_SPACE, COL_RED],
        [COL_PURPLE, COL_BLUE, COL_GREEN, COL_RED],
        [COL_PURPLE, COL_BLUE, COL_SPACE, COL_GREEN, COL_RED],
        [COL_PURPLE, COL_GREEN, COL_RED, COL_YELLOW, COL_BLUE, COL_BLUEA],
        [COL_PURPLE, COL_GREEN, COL_RED, COL_SPACE, COL_YELLOW, COL_BLUE, COL_BLUEA],
        [COL_PURPLE, COL_BLUE, COL_GREEN, COL_RED, COL_YELLOW, COL_PURPLEA, COL_RED, COL_BLUEA],
        [COL_PURPLE, COL_BLUE, COL_GREEN, COL_RED, COL_SPACE, COL_YELLOW, COL_PURPLEA, COL_RED, COL_BLUEA],
        [COL_PURPLE, COL_BLUE, COL_SPACE, COL_GREEN, COL_RED, COL_YELLOW, COL_PURPLEA, COL_SPACE, COL_RED, COL_BLUEA],//10
        [COL_PURPLE, COL_BLUE, COL_SPACE, COL_GREEN, COL_RED, COL_PLUS, COL_YELLOW, COL_PURPLEA, COL_SPACE, COL_RED, COL_BLUEA],//11
        [COL_PURPLE, COL_GREEN, COL_RED, COL_YELLOW, COL_BLUE, COL_BLUEA, COL_PURPLE, COL_GREEN, COL_RED, COL_YELLOW, COL_BLUE, COL_BLUEA],//12
        [COL_PURPLE, COL_GREEN, COL_RED, COL_YELLOW, COL_BLUE, COL_BLUEA, COL_PLUS, COL_PURPLE, COL_GREEN, COL_RED, COL_YELLOW, COL_BLUE, COL_BLUEA],//13
        [COL_PURPLE, COL_GREEN, COL_RED, COL_SPACE, COL_YELLOW, COL_BLUE, COL_BLUEA, COL_PURPLE, COL_GREEN, COL_RED, COL_SPACE, COL_YELLOW, COL_BLUE, COL_BLUEA],//14
        [COL_PURPLE, COL_GREEN, COL_RED, COL_SPACE, COL_YELLOW, COL_BLUE, COL_BLUEA, COL_PLUS, COL_PURPLE, COL_GREEN, COL_RED, COL_SPACE, COL_YELLOW, COL_BLUE, COL_BLUEA],//15,
        [COL_PURPLE, COL_BLUE, COL_GREEN, COL_RED, COL_YELLOW, COL_PURPLEA, COL_RED, COL_BLUEA, COL_PURPLE, COL_BLUE, COL_GREEN, COL_RED, COL_YELLOW, COL_PURPLEA, COL_RED, COL_BLUEA],//16
        [COL_PURPLE, COL_BLUE, COL_GREEN, COL_RED, COL_YELLOW, COL_PURPLEA, COL_RED, COL_BLUEA, COL_PLUS, COL_PURPLE, COL_BLUE, COL_GREEN, COL_RED, COL_YELLOW, COL_PURPLEA, COL_RED, COL_BLUEA],//17
        [COL_PURPLE, COL_BLUE, COL_GREEN, COL_RED, COL_SPACE, COL_YELLOW, COL_PURPLEA, COL_RED, COL_BLUEA, COL_PURPLE, COL_BLUE, COL_GREEN, COL_RED, COL_SPACE, COL_YELLOW, COL_PURPLEA, COL_RED, COL_BLUEA],//18
        [COL_PURPLE, COL_BLUE, COL_GREEN, COL_RED, COL_SPACE, COL_YELLOW, COL_PURPLEA, COL_RED, COL_BLUEA, COL_PLUS, COL_PURPLE, COL_BLUE, COL_GREEN, COL_RED, COL_SPACE, COL_YELLOW, COL_PURPLEA, COL_RED, COL_BLUEA]//19
    ];
    public static function getNoteScale(noteKey:Int, ?sizeChange:Int = 5, ?limit:Bool = true):Float {
        if (noteKey <= sizeChange) return 1;
        var size = sizeChange / noteKey;
        if (size < 0.28 && limit) size = 0.28;
        return size;
    }
    public static function getCurrentMania():Int {
        if (PlayState.SONG != null && PlayState.SONG.mania != null) {
            return Std.int(Math.min(noteAnimIndex.length, Math.max(1, PlayState.SONG.mania)));
        }
        return 4;
    }
    public static function getAnimArray():Array<String> {
        return animIndex[getCurrentMania()-1 % animIndex.length];
    }

    public static function getKeybind():Array<Array<FlxKey>> {
        var copyArray:Array<Array<FlxKey>>=[];
        for (key in controlMap[getCurrentMania()-1 % controlMap.length]) {
            copyArray.push(KeyboardControls.getKeybind(key));
        }
        return copyArray;
    }
    
    public static function getButtonbind():Array<Array<FlxGamepadInputID>> {
        var copyArray:Array<Array<FlxGamepadInputID>>=[];
        for (key in controlMap[getCurrentMania()-1]) {
            copyArray.push(GamepadControls.getButtonbind(key));
        }
        return copyArray;
    }

    public static function getColorIndex(data:Int):Int {
        var mania = getCurrentMania()-1;
        var getIndex = noteAnimIndex[mania];
        var index = getIndex[data % getIndex.length];
        return index;
    }
    private static function set_colArray(value:Array<String>):Array<String> {
        if (colArray != value) {
            if (value == null || value.length < 1) value = ['purple', 'blue', 'green', 'red', 'space', 'yellow', 'purplealt', 'redalt', 'bluealt'];
            colArray = value;
        }
        return value;
    }

    static function makecontrol(k:Int, dirs:Array<String>):Array<String> {
        var prefix = (k == 4) ? 'note_' : 'note_${k}K_';
        return [for (d in dirs) prefix + d];
    }
    //4k noteskin/splashskin/holdskin compability for ek
    public static function convertTo4K(index:Int):Int {
        return switch (index) {
            case LA | L2 | LA2: L;
            case DA | D2 | DA2: D;
            case UA | U2 | UA2 | C | C2 | P: U;
            case RA | R2 | RA2: R;
            default: index & 4;
        };
    }
}