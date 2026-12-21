package dge.input.device;

import flixel.util.FlxSave;
import flixel.input.keyboard.FlxKey;
import flixel.FlxG;
import dge.input.InputState;


class KeyboardControls {
    public static var defaultKeys:Map<String, Array<FlxKey>> = new Map<String, Array<FlxKey>>();
    public static var keyBinds:Map<String, Array<FlxKey>> = [
        //4K
        'note_left'		=> [A, LEFT],
		'note_down'		=> [S, DOWN],
		'note_up'		=> [W, UP],
		'note_right'	=> [D, RIGHT],
        
        //1K
        'note_1K_space' => [SPACE, NONE],

        //2K
        'note_2K_left'  => [A, LEFT],
        'note_2K_right' => [D, RIGHT],

        //3K
        'note_3K_left'  => [A, LEFT],
        'note_3K_space' => [SPACE, NONE],
        'note_3K_right' => [D, LEFT],

        //4K already exists at very top
        //5K
        'note_5K_left'  => [A, LEFT],
        'note_5K_down'  => [S, DOWN],
        'note_5K_space' => [SPACE, NONE],
        'note_5K_up'    => [W, UP],
        'note_5K_right' => [D, RIGHT],

        //6K
        'note_6K_left'  => [S, NONE],
        'note_6K_up'    => [D, NONE],
        'note_6K_right' => [F, NONE],
        'note_6K_left2' => [J, NONE],
        'note_6K_down'  => [K, NONE],
        'note_6K_right2'=> [L, NONE],

        //7K
        'note_7K_left'  => [S, NONE],
        'note_7K_up'    => [D, NONE],
        'note_7K_right' => [F, NONE],
        'note_7K_space' => [SPACE, NONE],
        'note_7K_left2' => [J, NONE],
        'note_7K_down'  => [K, NONE],
        'note_7K_right2'=> [L, NONE],

        //8K
        'note_8K_left'  => [A, NONE],
        'note_8K_down'  => [S, NONE],
        'note_8K_up'    => [D, NONE],
        'note_8K_right' => [F, NONE],
        'note_8K_left2' => [H, NONE],
        'note_8K_down2' => [J, NONE],
        'note_8K_up2'   => [K, NONE],
        'note_8K_right2'=> [L, NONE],

        //9K
        'note_9K_left'  => [A, NONE],
        'note_9K_down'  => [S, NONE],
        'note_9K_up'    => [D, NONE],
        'note_9K_right' => [F, NONE],
        'note_9K_space' => [SPACE, NONE],
        'note_9K_left2' => [H, NONE],
        'note_9K_down2' => [J, NONE],
        'note_9K_up2'   => [K, NONE],
        'note_9K_right2'=> [L, NONE],

        //10K
        'note_10K_left'     => [A, NONE],
        'note_10K_down'     => [S, NONE],
        'note_10K_space'    => [D, NONE],
        'note_10K_up'       => [F, NONE],
        'note_10K_right'    => [G, NONE],
        'note_10K_left2'    => [H, NONE],
        'note_10K_down2'    => [J, NONE],
        'note_10K_space_2'   => [K, NONE],
        'note_10K_up2'      => [L, NONE],
        'note_10K_right2'   => [SEMICOLON, NONE],

        //11K
        'note_11K_left'     => [A, NONE],
        'note_11K_down'     => [S, NONE],
        'note_11K_space'    => [D, NONE],
        'note_11K_up'       => [F, NONE],
        'note_11K_right'    => [G, NONE],
        'note_11K_plus'     => [SPACE, NONE],
        'note_11K_left2'    => [H, NONE],
        'note_11K_down2'    => [J, NONE],
        'note_11K_space_2'   => [K, NONE],
        'note_11K_up2'      => [L, NONE],
        'note_11K_right2'   => [SEMICOLON, NONE],

        //12K
        'note_12K_left'     =>  [A, NONE],
        'note_12K_up'       =>  [S, NONE],
        'note_12K_right'    =>  [D, NONE],
        'note_12K_left2'    =>  [F, NONE],
        'note_12K_down'     =>  [G, NONE],
        'note_12K_right2'   =>  [H, NONE],
        'note_12K_left_2'   =>  [B, NONE],
        'note_12K_up_2'     =>  [N, NONE],
        'note_12K_right_2'  =>  [M, NONE],
        'note_12K_left2_2'  =>  [COMMA, NONE],
        'note_12K_down_2'   =>  [PERIOD, NONE],
        'note_12K_right2_2' =>  [SLASH, NONE],

        //13K
        'note_13K_left'     =>  [A, NONE],
        'note_13K_up'       =>  [S, NONE],
        'note_13K_right'    =>  [D, NONE],
        'note_13K_left2'    =>  [F, NONE],
        'note_13K_down'     =>  [G, NONE],
        'note_13K_right2'   =>  [H, NONE],
        'note_13K_plus'     =>  [SPACE, NONE],
        'note_13K_left_2'   =>  [B, NONE],
        'note_13K_up_2'     =>  [N, NONE],
        'note_13K_right_2'  =>  [M, NONE],
        'note_13K_left2_2'  =>  [COMMA, NONE],
        'note_13K_down_2'   =>  [PERIOD, NONE],
        'note_13K_right2_2' =>  [SLASH, NONE],

        //14K
        'note_14K_left'     =>  [A, NONE],
        'note_14K_up'       =>  [S, NONE],
        'note_14K_right'    =>  [D, NONE],
        'note_14K_space'    =>  [F, NONE],
        'note_14K_left2'    =>  [G, NONE],
        'note_14K_down'     =>  [H, NONE],
        'note_14K_right2'   =>  [J, NONE],
        'note_14K_left_2'   =>  [V, NONE],
        'note_14K_up_2'     =>  [B, NONE],
        'note_14K_right_2'  =>  [N, NONE],
        'note_14K_space_2'  =>  [M, NONE],
        'note_14K_left2_2'  =>  [COMMA, NONE],
        'note_14K_down_2'   =>  [PERIOD, NONE],
        'note_14K_right2_2' =>  [SLASH, NONE],
        
        //15K
        'note_15K_left'     =>  [A, NONE],
        'note_15K_up'       =>  [S, NONE],
        'note_15K_right'    =>  [D, NONE],
        'note_15K_space'    =>  [F, NONE],
        'note_15K_left2'    =>  [G, NONE],
        'note_15K_down'     =>  [H, NONE],
        'note_15K_right2'   =>  [J, NONE],
        'note_15K_plus'     =>  [SPACE, NONE],
        'note_15K_left_2'   =>  [V, NONE],
        'note_15K_up_2'     =>  [B, NONE],
        'note_15K_right_2'  =>  [N, NONE],
        'note_15K_space_2'  =>  [M, NONE],
        'note_15K_left2_2'  =>  [COMMA, NONE],
        'note_15K_down_2'   =>  [PERIOD, NONE],
        'note_15K_right2_2' =>  [SLASH, NONE],

        //16K
        'note_16K_left'     =>  [A, NONE],
        'note_16K_down'     =>  [S, NONE],
        'note_16K_up'       =>  [D, NONE],
        'note_16K_right'    =>  [F, NONE],
        'note_16K_left2'    =>  [G, NONE],
        'note_16K_down2'    =>  [H, NONE],
        'note_16K_up2'      =>  [J, NONE],
        'note_16K_right2'   =>  [K, NONE],
        'note_16K_left_2'   =>  [C, NONE],
        'note_16K_down_2'   =>  [V, NONE],
        'note_16K_up_2'     =>  [B, NONE],
        'note_16K_right_2'  =>  [N, NONE],
        'note_16K_left2_2'  =>  [M, NONE],
        'note_16K_down2_2'  =>  [COMMA, NONE],
        'note_16K_up2_2'    =>  [PERIOD, NONE],
        'note_16K_right2_2' =>  [SLASH, NONE],

        //17K
        'note_17K_left'     =>  [A, NONE],
        'note_17K_down'     =>  [S, NONE],
        'note_17K_up'       =>  [D, NONE],
        'note_17K_right'    =>  [F, NONE],
        'note_17K_left2'    =>  [G, NONE],
        'note_17K_down2'    =>  [H, NONE],
        'note_17K_up2'      =>  [J, NONE],
        'note_17K_right2'   =>  [K, NONE],
        'note_17K_plus'     =>  [SPACE, NONE],
        'note_17K_left_2'   =>  [C, NONE],
        'note_17K_down_2'   =>  [V, NONE],
        'note_17K_up_2'     =>  [B, NONE],
        'note_17K_right_2'  =>  [N, NONE],
        'note_17K_left2_2'  =>  [M, NONE],
        'note_17K_down2_2'  =>  [COMMA, NONE],
        'note_17K_up2_2'    =>  [PERIOD, NONE],
        'note_17K_right2_2' =>  [SLASH, NONE],

        //18K
        'note_18K_left'     =>  [A, NONE],
        'note_18K_down'     =>  [S, NONE],
        'note_18K_up'       =>  [D, NONE],
        'note_18K_right'    =>  [F, NONE],
        'note_18K_space'    =>  [G, NONE],
        'note_18K_left2'    =>  [H, NONE],
        'note_18K_down2'    =>  [J, NONE],
        'note_18K_up2'      =>  [K, NONE],
        'note_18K_right2'   =>  [L, NONE],
        'note_18K_left_2'   =>  [X, NONE],
        'note_18K_down_2'   =>  [C, NONE],
        'note_18K_up_2'     =>  [V, NONE],
        'note_18K_right_2'  =>  [B, NONE],
        'note_18K_space_2'  =>  [N, NONE],
        'note_18K_left2_2'  =>  [M, NONE],
        'note_18K_down2_2'  =>  [COMMA, NONE],
        'note_18K_up2_2'    =>  [PERIOD, NONE],
        'note_18K_right2_2' =>  [SLASH, NONE],

        //19K
        'note_19K_left'     =>  [A, NONE],
        'note_19K_down'     =>  [S, NONE],
        'note_19K_up'       =>  [D, NONE],
        'note_19K_right'    =>  [F, NONE],
        'note_19K_space'    =>  [G, NONE],
        'note_19K_left2'    =>  [H, NONE],
        'note_19K_down2'    =>  [J, NONE],
        'note_19K_up2'      =>  [K, NONE],
        'note_19K_right2'   =>  [L, NONE],
        'note_19K_plus'     =>  [SPACE, NONE],
        'note_19K_left_2'   =>  [X, NONE],
        'note_19K_down_2'   =>  [C, NONE],
        'note_19K_up_2'     =>  [V, NONE],
        'note_19K_right_2'  =>  [B, NONE],
        'note_19K_space_2'  =>  [N, NONE],
        'note_19K_left2_2'  =>  [M, NONE],
        'note_19K_down2_2'  =>  [COMMA, NONE],
        'note_19K_up2_2'    =>  [PERIOD, NONE],
        'note_19K_right2_2' =>  [SLASH, NONE],

		'ui_left'		=> [A, LEFT],
		'ui_down'		=> [S, DOWN],
		'ui_up'			=> [W, UP],
		'ui_right'		=> [D, RIGHT],
		
		'accept'		=> [SPACE, ENTER],
		'back'			=> [BACKSPACE, ESCAPE],
		'pause'			=> [ENTER, ESCAPE],
		'reset'			=> [R, NONE],
		
		'volume_mute'	=> [ZERO, NONE],
		'volume_up'		=> [NUMPADPLUS, PLUS],
		'volume_down'	=> [NUMPADMINUS, MINUS],
		
		'debug_1'		=> [SEVEN, NONE],
		'debug_2'		=> [EIGHT, NONE]
    ];
    public static function init() {
        loadDefaultKeybind();
        var save:FlxSave = new FlxSave();
        save.bind('controls_v2', 'ninjamuffin99');//legacy bind
        if (save != null && save.data.customControls != null) {
            var loadC:Map<String, Array<FlxKey>> = save.data.customControls;
            for (control => key in loadC) {
                keyBinds.set(control, key);
            }
        }
    }
    public static function loadDefaultKeybind() {
        defaultKeys = keyBinds.copy();
    }

    public static function saveKeybind() {
        var save:FlxSave = new FlxSave();
        save.bind('controls_v2', 'ninjamuffin99');//legacy bind
        if (save != null) {
            save.data.customControls = keyBinds;
            save.flush();
        }
    }
    public static function getKeybind(control:String):Array<FlxKey> {
        var copiedArray:Array<FlxKey> = keyBinds.get(control).copy();
        var i:Int = 0;
        var len:Int = copiedArray.length;
        while (i < len) {
            if (copiedArray[i] == NONE) {
                copiedArray.remove(NONE);
                --i;
            }
            i++;
            len = copiedArray.length;
        }
        return copiedArray;
    }
    public static function reloadControls() {
		TitleState.muteKeys = getKeybind('volume_mute');
		TitleState.volumeDownKeys = getKeybind('volume_down');
		TitleState.volumeUpKeys = getKeybind('volume_up');
		FlxG.sound.muteKeys = TitleState.muteKeys;
		FlxG.sound.volumeDownKeys = TitleState.volumeDownKeys;
		FlxG.sound.volumeUpKeys = TitleState.volumeUpKeys;
	}

    public static function checkKey(control:String, state:InputState = JP):Bool {
        var keys:Array<FlxKey> = getKeybind(control);
        for (key in keys) {
            switch (state) {
                case PRESSED | P:
                    if (FlxG.keys.checkStatus(key, PRESSED)) return true;
                case JUST_RELEASED | JR:
                    if (FlxG.keys.checkStatus(key, JUST_RELEASED)) return true;
                case JUST_PRESSED | JP:
                    if (FlxG.keys.checkStatus(key, JUST_PRESSED)) return true;
            }
        }
        return false;
    }  
}