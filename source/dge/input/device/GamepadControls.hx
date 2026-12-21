package dge.input.device;

import flixel.util.FlxSave;
import flixel.input.gamepad.FlxGamepadInputID;
import flixel.input.gamepad.FlxGamepad;
import flixel.FlxG;
import dge.input.InputState;

class GamepadControls {
    public static var defaultButtons:Map<String, Array<FlxGamepadInputID>> = new Map<String, Array<FlxGamepadInputID>>();
    public static var buttonBinds:Map<String, Array<FlxGamepadInputID>> = [
        //4K
        'note_left'     => [DPAD_LEFT, X],
        'note_down'     => [DPAD_DOWN, A],
        'note_up'       => [DPAD_UP, Y],
        'note_right'    => [DPAD_RIGHT, B],

        //1K
        'note_1K_space' => [RIGHT_SHOULDER, NONE],

        //2K
        'note_2K_left'  => [DPAD_LEFT, X],
        'note_2K_right' => [DPAD_RIGHT, B],
        
        //3K
        'note_3K_left'  => [DPAD_LEFT, X],
        'note_3K_space' => [RIGHT_SHOULDER, NONE],
        'note_3K_right' => [DPAD_RIGHT, B],
        
        //5K
        'note_5K_left'  => [DPAD_LEFT, X],
        'note_5K_down'  => [DPAD_DOWN, A],
        'note_5K_space' => [RIGHT_SHOULDER, NONE],
        'note_5K_up'    => [DPAD_UP, Y],
        'note_5K_right' => [DPAD_RIGHT, B],

        //6K
        'note_6K_left'  => [DPAD_LEFT, NONE],
        'note_6K_up'    => [DPAD_DOWN, NONE],
        'note_6K_right' => [DPAD_RIGHT, NONE],
        'note_6K_left2' => [X, NONE],
        'note_6K_down'  => [A, NONE],
        'note_6K_right2'=> [B, NONE],

        //7K
        'note_7K_left'  => [DPAD_LEFT, NONE],
        'note_7K_up'    => [DPAD_DOWN, NONE],
        'note_7K_right' => [DPAD_RIGHT, NONE],
        'note_7K_space' => [RIGHT_SHOULDER, NONE],
        'note_7K_left2' => [X, NONE],
        'note_7K_down'  => [A, NONE],
        'note_7K_right2'=> [B, NONE],

        //8K
        'note_8K_left'  => [DPAD_LEFT, NONE],
        'note_8K_down'  => [DPAD_DOWN, NONE],
        'note_8K_up'    => [DPAD_UP, NONE],
        'note_8K_right' => [DPAD_RIGHT, NONE],
        'note_8K_left2' => [X, NONE],
        'note_8K_down2' => [A, NONE],
        'note_8K_up2'   => [Y, NONE],
        'note_8K_right2'=> [B, NONE],

        //9K
        'note_9K_left'  => [DPAD_LEFT, NONE],
        'note_9K_down'  => [DPAD_DOWN, NONE],
        'note_9K_up'    => [DPAD_UP, NONE],
        'note_9K_right' => [DPAD_RIGHT, NONE],
        'note_9K_space' => [RIGHT_SHOULDER, NONE],
        'note_9K_left2' => [X, NONE],
        'note_9K_down2' => [A, NONE],
        'note_9K_up2'   => [Y, NONE],
        'note_9K_right2'=> [B, NONE],

        //10K
        'note_10K_left'     => [NONE, NONE],
        'note_10K_down'     => [NONE, NONE],
        'note_10K_space'    => [NONE, NONE],
        'note_10K_up'       => [NONE, NONE],
        'note_10K_right'    => [NONE, NONE],
        'note_10K_left2'    => [NONE, NONE],
        'note_10K_down2'    => [NONE, NONE],
        'note_10K_space_2'   => [NONE, NONE],
        'note_10K_up2'      => [NONE, NONE],
        'note_10K_right2'   => [NONE, NONE],

        //11K
        'note_11K_left'     => [NONE, NONE],
        'note_11K_down'     => [NONE, NONE],
        'note_11K_space'    => [NONE, NONE],
        'note_11K_up'       => [NONE, NONE],
        'note_11K_right'    => [NONE, NONE],
        'note_11K_plus'     => [NONE, NONE],
        'note_11K_left2'    => [NONE, NONE],
        'note_11K_down2'    => [NONE, NONE],
        'note_11K_space_2'  => [NONE, NONE],
        'note_11K_up2'      => [NONE, NONE],
        'note_11K_right2'   => [NONE, NONE],

        //12K
        'note_12K_left'     =>  [NONE, NONE],
        'note_12K_up'       =>  [NONE, NONE],
        'note_12K_right'    =>  [NONE, NONE],
        'note_12K_left2'    =>  [NONE, NONE],
        'note_12K_down'     =>  [NONE, NONE],
        'note_12K_right2'   =>  [NONE, NONE],
        'note_12K_left_2'   =>  [NONE, NONE],
        'note_12K_up_2'     =>  [NONE, NONE],
        'note_12K_right_2'  =>  [NONE, NONE],
        'note_12K_left2_2'  =>  [NONE, NONE],
        'note_12K_down_2'   =>  [NONE, NONE],
        'note_12K_right2_2' =>  [NONE, NONE],

        //13K
        'note_13K_left'     =>  [NONE, NONE],
        'note_13K_up'       =>  [NONE, NONE],
        'note_13K_right'    =>  [NONE, NONE],
        'note_13K_left2'    =>  [NONE, NONE],
        'note_13K_down'     =>  [NONE, NONE],
        'note_13K_right2'   =>  [NONE, NONE],
        'note_13K_plus'     =>  [NONE, NONE],
        'note_13K_left_2'   =>  [NONE, NONE],
        'note_13K_up_2'     =>  [NONE, NONE],
        'note_13K_right_2'  =>  [NONE, NONE],
        'note_13K_left2_2'  =>  [NONE, NONE],
        'note_13K_down_2'   =>  [NONE, NONE],
        'note_13K_right2_2' =>  [NONE, NONE],

        //14K
        'note_14K_left'     =>  [NONE, NONE],
        'note_14K_up'       =>  [NONE, NONE],
        'note_14K_right'    =>  [NONE, NONE],
        'note_14K_space'    =>  [NONE, NONE],
        'note_14K_left2'    =>  [NONE, NONE],
        'note_14K_down'     =>  [NONE, NONE],
        'note_14K_right2'   =>  [NONE, NONE],
        'note_14K_left_2'   =>  [NONE, NONE],
        'note_14K_up_2'     =>  [NONE, NONE],
        'note_14K_right_2'  =>  [NONE, NONE],
        'note_14K_space_2'  =>  [NONE, NONE],
        'note_14K_left2_2'  =>  [NONE, NONE],
        'note_14K_down_2'   =>  [NONE, NONE],
        'note_14K_right2_2' =>  [NONE, NONE],
        
        //15K
        'note_15K_left'     =>  [NONE, NONE],
        'note_15K_up'       =>  [NONE, NONE],
        'note_15K_right'    =>  [NONE, NONE],
        'note_15K_space'    =>  [NONE, NONE],
        'note_15K_left2'    =>  [NONE, NONE],
        'note_15K_down'     =>  [NONE, NONE],
        'note_15K_right2'   =>  [NONE, NONE],
        'note_15K_plus'     =>  [NONE, NONE],
        'note_15K_left_2'   =>  [NONE, NONE],
        'note_15K_up_2'     =>  [NONE, NONE],
        'note_15K_right_2'  =>  [NONE, NONE],
        'note_15K_space_2'  =>  [NONE, NONE],
        'note_15K_left2_2'  =>  [NONE, NONE],
        'note_15K_down_2'   =>  [NONE, NONE],
        'note_15K_right2_2' =>  [NONE, NONE],

        //16K
        'note_16K_left'     =>  [NONE, NONE],
        'note_16K_down'     =>  [NONE, NONE],
        'note_16K_up'       =>  [NONE, NONE],
        'note_16K_right'    =>  [NONE, NONE],
        'note_16K_left2'    =>  [NONE, NONE],
        'note_16K_down2'    =>  [NONE, NONE],
        'note_16K_up2'      =>  [NONE, NONE],
        'note_16K_right2'   =>  [NONE, NONE],
        'note_16K_left_2'   =>  [NONE, NONE],
        'note_16K_down_2'   =>  [NONE, NONE],
        'note_16K_up_2'     =>  [NONE, NONE],
        'note_16K_right_2'  =>  [NONE, NONE],
        'note_16K_left2_2'  =>  [NONE, NONE],
        'note_16K_down2_2'  =>  [NONE, NONE],
        'note_16K_up2_2'    =>  [NONE, NONE],
        'note_16K_right2_2' =>  [NONE, NONE],

        //17K
        'note_17K_left'     =>  [NONE, NONE],
        'note_17K_down'     =>  [NONE, NONE],
        'note_17K_up'       =>  [NONE, NONE],
        'note_17K_right'    =>  [NONE, NONE],
        'note_17K_left2'    =>  [NONE, NONE],
        'note_17K_down2'    =>  [NONE, NONE],
        'note_17K_up2'      =>  [NONE, NONE],
        'note_17K_right2'   =>  [NONE, NONE],
        'note_17K_plus'     =>  [NONE, NONE],
        'note_17K_left_2'   =>  [NONE, NONE],
        'note_17K_down_2'   =>  [NONE, NONE],
        'note_17K_up_2'     =>  [NONE, NONE],
        'note_17K_right_2'  =>  [NONE, NONE],
        'note_17K_left2_2'  =>  [NONE, NONE],
        'note_17K_down2_2'  =>  [NONE, NONE],
        'note_17K_up2_2'    =>  [NONE, NONE],
        'note_17K_right2_2' =>  [NONE, NONE],

        //18K
        'note_18K_left'     =>  [NONE, NONE],
        'note_18K_down'     =>  [NONE, NONE],
        'note_18K_up'       =>  [NONE, NONE],
        'note_18K_right'    =>  [NONE, NONE],
        'note_18K_space'    =>  [NONE, NONE],
        'note_18K_left2'    =>  [NONE, NONE],
        'note_18K_down2'    =>  [NONE, NONE],
        'note_18K_up2'      =>  [NONE, NONE],
        'note_18K_right2'   =>  [NONE, NONE],
        'note_18K_left_2'   =>  [NONE, NONE],
        'note_18K_down_2'   =>  [NONE, NONE],
        'note_18K_up_2'     =>  [NONE, NONE],
        'note_18K_right_2'  =>  [NONE, NONE],
        'note_18K_left2_2'  =>  [NONE, NONE],
        'note_18K_down2_2'  =>  [NONE, NONE],
        'note_18K_up2_2'    =>  [NONE, NONE],
        'note_18K_right2_2' =>  [NONE, NONE],

        //19K
        'note_19K_left'     =>  [NONE, NONE],
        'note_19K_down'     =>  [NONE, NONE],
        'note_19K_up'       =>  [NONE, NONE],
        'note_19K_right'    =>  [NONE, NONE],
        'note_19K_space'    =>  [NONE, NONE],
        'note_19K_left2'    =>  [NONE, NONE],
        'note_19K_down2'    =>  [NONE, NONE],
        'note_19K_up2'      =>  [NONE, NONE],
        'note_19K_right2'   =>  [NONE, NONE],
        'note_19K_plus'     =>  [NONE, NONE],
        'note_19K_left_2'   =>  [NONE, NONE],
        'note_19K_down_2'   =>  [NONE, NONE],
        'note_19K_up_2'     =>  [NONE, NONE],
        'note_19K_right_2'  =>  [NONE, NONE],
        'note_19K_left2_2'  =>  [NONE, NONE],
        'note_19K_down2_2'  =>  [NONE, NONE],
        'note_19K_up2_2'    =>  [NONE, NONE],
        'note_19K_right2_2' =>  [NONE, NONE],

        'ui_left'       => [DPAD_LEFT, LEFT_STICK_DIGITAL_LEFT],
        'ui_down'       => [DPAD_DOWN, LEFT_STICK_DIGITAL_DOWN],
        'ui_up'         => [DPAD_UP, LEFT_STICK_DIGITAL_UP],
        'ui_right'      => [DPAD_RIGHT, LEFT_STICK_DIGITAL_RIGHT],
        
        'accept'        => [A, START],
        'back'          => [B, BACK],
        'pause'         => [START, NONE],
        'reset'         => [RIGHT_STICK_CLICK, NONE],
        
        'debug_1'       => [LEFT_TRIGGER, NONE],
        'debug_2'       => [RIGHT_TRIGGER, NONE]
    ];

    public static function init() {
        loadDefaultButtonbind();
        var save:FlxSave = new FlxSave();
        save.bind('gamepad_controls_v2', 'ninjamuffin99'); // legacy gamepad bind
        if (save != null && save.data.customGamepadControls != null) {
            var loadC:Map<String, Array<FlxGamepadInputID>> = save.data.customGamepadControls;
            for (control => button in loadC) {
                buttonBinds.set(control, button);
            }
        }
    }

    public static function loadDefaultButtonbind() {
        defaultButtons = buttonBinds.copy();
    }

    public static function saveButtonbind() {
        var save:FlxSave = new FlxSave();
        save.bind('gamepad_controls_v2', 'ninjamuffin99');
        if (save != null) {
            save.data.customGamepadControls = buttonBinds;
            save.flush();
        }
    }

    public static function getButtonbind(control:String):Array<FlxGamepadInputID> {
        var buttons:Array<FlxGamepadInputID> = buttonBinds.get(control);
        if (buttons == null) return [];

        var copiedArray:Array<FlxGamepadInputID> = buttons.copy();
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

    public static function checkButton(control:String, state:InputState = JP):Bool {
        var gamepad:FlxGamepad = FlxG.gamepads.lastActive;
        if (gamepad == null) return false;

        var buttons:Array<FlxGamepadInputID> = getButtonbind(control);
        for (button in buttons) {
            switch (state) {
                case PRESSED | P:
                    if (gamepad.checkStatus(button, PRESSED)) return true;
                case JUST_RELEASED | JR:
                    if (gamepad.checkStatus(button, JUST_RELEASED)) return true;
                case JUST_PRESSED | JP:
                    if (gamepad.checkStatus(button, JUST_PRESSED)) return true;
            }
        }
        return false;
    }
}