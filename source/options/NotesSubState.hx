package options;

#if mobile
import dge.obj.mobile.VirtualButton;
#end
#if desktop
import Discord.DiscordClient;
#end
import flash.text.TextField;
import flixel.text.FlxText;
import flixel.FlxG;
import flixel.FlxSprite;
import flixel.addons.display.FlxGridOverlay;
import flixel.group.FlxGroup.FlxTypedGroup;
import flixel.math.FlxMath;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import lime.utils.Assets;
import flixel.FlxSubState;
import flash.text.TextField;
import flixel.FlxG;
import flixel.FlxSprite;
import flixel.util.FlxSave;
import haxe.Json;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import flixel.util.FlxTimer;
import flixel.input.keyboard.FlxKey;
import flixel.graphics.FlxGraphic;
import flixel.input.gamepad.FlxGamepad;
import dge.backend.EKUtil;

using StringTools;

import dge.shaders.ColorSwap;
import dge.const.GlobalVar;
import dge.obj.ui.ScrollableSprite;


class NotesSubState extends MusicBeatSubstate
{
	private static var curSelected:Int = 0;
	private static var typeSelected:Int = 0;
	private var grpNumbers:FlxTypedGroup<Alphabet>;
	private var grpNotes:FlxTypedGroup<ScrollableSprite>;
	private var shaderArray:Array<ColorSwap> = [];
	var curValue:Float = 0;
	var holdTime:Float = 0;
	var nextAccept:Int = 5;
	
	var blackBG:FlxSprite;
	var hsbText:Alphabet;
	
	var posX = 230 + (CoolUtil.getXFrom1280P());
	var yPos:Float = 275;
	#if mobile
	private var touch:TouchUtil = new TouchUtil();
	private var leftButton:VirtualButton;
	private var rightButton:VirtualButton;
	private var enterButton:VirtualButton;
	private var resetButton:VirtualButton;
	private var xButton:VirtualButton;
	#end
	private var currentMania:Int = 4;
	var tipText:FlxText;
	public function new() {
		super();
		
		var indexTarget = EKUtil.noteAnimIndex[currentMania-1];
		
		var gfx = Paths.image(GlobalVar.menuBackground);
		if (gfx == null) gfx = Paths.image('menuDesat');
		var bg:FlxSprite = new FlxSprite().loadGraphic(gfx);
		bg.color = 0xFFea71fd;
		CoolUtil.fitBackground(bg);
		bg.antialiasing = ClientPrefs.globalAntialiasing;
		add(bg);
		
		blackBG = new FlxSprite(posX - 25, yPos-25).makeGraphic(870, 200, FlxColor.BLACK);
		blackBG.alpha = 0.4;
		add(blackBG);

		grpNotes = new FlxTypedGroup<ScrollableSprite>();
		add(grpNotes);
		grpNumbers = new FlxTypedGroup<Alphabet>();
		add(grpNumbers);
		
		var animations:Array<String> = EKUtil.colArray;
		for (i in 0...currentMania) {
			var animIndex = indexTarget[i % indexTarget.length];
			for (j in 0...3) {
				var optionText:Alphabet = new Alphabet(posX + (225 * j) + 250, yPos+45, Std.string(ClientPrefs.arrowHSV[currentMania][i][j]), true);
				optionText.distancePerItem.y = 165;
				optionText.distancePerItem.x = 0;
				optionText.isMenuItem = true;
				optionText.targetY = i - curSelected;
				optionText.snapToPosition();
				grpNumbers.add(optionText);
			}

			var note:ScrollableSprite = new ScrollableSprite(posX, yPos-5, 0, 165);
			note.frames = Paths.getSparrowAtlas(ClientPrefs.dflnoteskin);
			note.animation.addByPrefix('idle', animations[animIndex] + '0');
			note.animation.play('idle');
			note.antialiasing = ClientPrefs.globalAntialiasing;
			note.updateHitbox();
			note.targetY = i - curSelected;
			note.snapToPosition();
			grpNotes.add(note);

			var newShader:ColorSwap = new ColorSwap();
			note.shader = newShader.shader;
			newShader.hue = ClientPrefs.arrowHSV[currentMania-1][i][0] / 360;
			newShader.saturation = ClientPrefs.arrowHSV[currentMania-1][i][1] / 100;
			newShader.brightness = ClientPrefs.arrowHSV[currentMania-1][i][2] / 100;
			shaderArray.push(newShader);
		}

		hsbText = new Alphabet(posX + 560, yPos+25, "Hue    Saturation  Brightness", false);
		hsbText.scaleX = 0.6;
		hsbText.scaleY = 0.6;
		add(hsbText);

		#if mobile
		leftButton = new VirtualButton(0, FlxG.height-151, 'left');
		leftButton.visible = false;
		leftButton.disableInput = true;
		add(leftButton);
		rightButton = new VirtualButton(125, FlxG.height-151, 'right');
		rightButton.visible = false;
		rightButton.disableInput = true;
		add(rightButton);
		enterButton = new VirtualButton(FlxG.width-151, FlxG.height-125, 'enter');
		add(enterButton);
		resetButton = new VirtualButton(0, FlxG.height-276, 'r');
		add(resetButton);
		xButton = new VirtualButton(125, FlxG.height-276, 'x');
		add(xButton);
		#end

		var textBG:FlxSprite = new FlxSprite(0, FlxG.height - 26).makeGraphic(FlxG.width, 26, 0xFF000000);
		textBG.alpha = 0.6;
		add(textBG);
		var leText:String = "Press X to change Key Count.(Current: " + currentMania + ')';
		var size:Int = 18;
		tipText = new FlxText(textBG.x, textBG.y + 4, FlxG.width, leText, size);
		tipText.setFormat(Paths.font("vcr.ttf"), size, FlxColor.WHITE, RIGHT);
		tipText.scrollFactor.set();
		add(tipText);

		changeSelection();
	}

	var changingNote:Bool = false;
	override function update(elapsed:Float) {
		if(changingNote) {
			if(holdTime < 0.5) {
				if(controls.UI_LEFT_P #if mobile || leftButton.justPressed #end) {
					updateValue(-1);
					FlxG.sound.play(Paths.sound('scrollMenu'));
				} else if(controls.UI_RIGHT_P #if mobile || rightButton.justPressed #end) {
					updateValue(1);
					FlxG.sound.play(Paths.sound('scrollMenu'));
				} else if(controls.RESET #if mobile || resetButton.justPressed #end) {
					resetValue(curSelected, typeSelected);
					FlxG.sound.play(Paths.sound('scrollMenu'));
				}
				if(controls.UI_LEFT_R || controls.UI_RIGHT_R #if mobile || leftButton.justReleased || rightButton.justReleased #end) {
					holdTime = 0;
				} else if(controls.UI_LEFT || controls.UI_RIGHT #if mobile || leftButton.pressed || rightButton.pressed #end) {
					holdTime += elapsed;
				}
			} else {
				var add:Float = 90;
				switch(typeSelected) {
					case 1 | 2: add = 50;
				}
				if(controls.UI_LEFT #if mobile || leftButton.pressed #end) {
					updateValue(elapsed * -add);
				} else if(controls.UI_RIGHT #if mobile ||  rightButton.pressed #end) {
					updateValue(elapsed * add);
				}
				if(controls.UI_LEFT_R || controls.UI_RIGHT_R #if mobile || leftButton.justReleased || rightButton.justReleased #end) {
					FlxG.sound.play(Paths.sound('scrollMenu'));
					holdTime = 0;
				}
			}
		} else {
			var gamepad = FlxG.gamepads.lastActive;
			if (FlxG.keys.justPressed.X || (gamepad != null && gamepad.justPressed.X) #if mobile || xButton.justPressed #end) {
				currentMania += 1;
				if (currentMania > EKUtil.noteAnimIndex.length) currentMania = 1;
				if (tipText != null) tipText.text = "Press X to change Key Count.(Current: " + currentMania + ')';
				reloadUI();
			}
			if (controls.UI_UP_P #if mobile || touch.swipeUp() #end) {
				changeSelection(-1);
				FlxG.sound.play(Paths.sound('scrollMenu'));
			}
			if (controls.UI_DOWN_P #if mobile || touch.swipeDown() #end) {
				changeSelection(1);
				FlxG.sound.play(Paths.sound('scrollMenu'));
			}
			if (controls.UI_LEFT_P #if mobile || touch.swipeLeft() #end) {
				changeType(-1);
				FlxG.sound.play(Paths.sound('scrollMenu'));
			}
			if (controls.UI_RIGHT_P #if mobile || touch.swipeRight() #end) {
				changeType(1);
				FlxG.sound.play(Paths.sound('scrollMenu'));
			}
			if(controls.RESET #if mobile || resetButton.justPressed #end) {
				for (i in 0...3) {
					resetValue(curSelected, i);
				}
				FlxG.sound.play(Paths.sound('scrollMenu'));
			}
			if ((controls.ACCEPT #if mobile || enterButton.justPressed  #end) && nextAccept <= 0) {
				FlxG.sound.play(Paths.sound('scrollMenu'));
				changingNote = true;
				#if mobile
				leftButton.visible = true;
				rightButton.visible = true;
				leftButton.disableInput = false;
				rightButton.disableInput = false;
				#end
				holdTime = 0;
				for (i in 0...grpNumbers.length) {
					var item = grpNumbers.members[i];
					item.alpha = 0;
					if ((curSelected * 3) + typeSelected == i) {
						item.alpha = 1;
					}
				}
				for (i in 0...grpNotes.length) {
					var item = grpNotes.members[i];
					item.alpha = 0;
					if (curSelected == i) {
						item.alpha = 1;
					}
				}
				super.update(elapsed);
				return;
			}
		}

		if (controls.BACK || (changingNote && (controls.ACCEPT #if mobile || enterButton.justPressed #end))) {
			if(!changingNote) {
				close();
			} else {
				changeSelection();
			}
			changingNote = false;
			#if mobile
				leftButton.visible = false;
				rightButton.visible = false;
				leftButton.disableInput = true;
				rightButton.disableInput = true;
			#end
			FlxG.sound.play(Paths.sound('cancelMenu'));
		}

		if(nextAccept > 0) {
			nextAccept -= 1;
		}
		super.update(elapsed);
	}

	function changeSelection(change:Int = 0) {
		curSelected += change;
		if (curSelected < 0)
			curSelected = currentMania-1;
		if (curSelected >= currentMania)
			curSelected = 0;

		curValue = ClientPrefs.arrowHSV[currentMania-1][curSelected][typeSelected];
		updateValue();
		var bsN:Int = 0;
		for (i in 0...grpNumbers.length) {
			var item = grpNumbers.members[i];
			item.alpha = 0.6;
			if ((curSelected * 3) + typeSelected == i) {
				item.alpha = 1;
			}
			item.targetY = Math.floor(bsN/3) - curSelected;
			bsN++;
		}
		var bs:Int = 0;
		for (i in 0...grpNotes.length) {
			var item = grpNotes.members[i];
			item.alpha = 0.6;
			item.scale.set(0.75, 0.75);
			if (curSelected == i) {
				item.alpha = 1;
				item.scale.set(1, 1);
			}
			item.targetY = bs - curSelected;
			bs++;
		}
		FlxG.sound.play(Paths.sound('scrollMenu'));
	}

	function changeType(change:Int = 0) {
		typeSelected += change;
		if (typeSelected < 0)
			typeSelected = 2;
		if (typeSelected > 2)
			typeSelected = 0;

		curValue = ClientPrefs.arrowHSV[currentMania-1][curSelected][typeSelected];
		updateValue();

		for (i in 0...grpNumbers.length) {
			var item = grpNumbers.members[i];
			item.alpha = 0.6;
			if ((curSelected * 3) + typeSelected == i) {
				item.alpha = 1;
			}
		}
	}

	function resetValue(selected:Int, type:Int) {
		curValue = 0;
		ClientPrefs.arrowHSV[currentMania-1][selected][type] = 0;
		switch(type) {
			case 0: shaderArray[selected].hue = 0;
			case 1: shaderArray[selected].saturation = 0;
			case 2: shaderArray[selected].brightness = 0;
		}

		var item = grpNumbers.members[(selected * 3) + type];
		item.text = '0';

		var add = (40 * (item.letters.length - 1)) / 2;
		for (letter in item.letters)
		{
			letter.offset.x += add;
		}
	}
	function updateValue(change:Float = 0) {
		curValue += change;
		var roundedValue:Int = Math.round(curValue);
		var max:Float = 180;
		switch(typeSelected) {
			case 1 | 2: max = 100;
		}

		if(roundedValue < -max) {
			curValue = -max;
		} else if(roundedValue > max) {
			curValue = max;
		}
		roundedValue = Math.round(curValue);
		ClientPrefs.arrowHSV[currentMania-1][curSelected][typeSelected] = roundedValue;

		switch(typeSelected) {
			case 0: shaderArray[curSelected].hue = roundedValue / 360;
			case 1: shaderArray[curSelected].saturation = roundedValue / 100;
			case 2: shaderArray[curSelected].brightness = roundedValue / 100;
		}

		var item = grpNumbers.members[(curSelected * 3) + typeSelected];
		item.text = Std.string(roundedValue);

		var add = (40 * (item.letters.length - 1)) / 2;
		for (letter in item.letters)
		{
			letter.offset.x += add;
			if(roundedValue < 0) letter.offset.x += 10;
		}
	}
	function reloadUI() {
		//clear ui
		while(grpNumbers.members.length > 0) {
			var item = grpNumbers.members[0];
			grpNumbers.remove(item, true);
			item.destroy();
		}
		while(grpNotes.members.length > 0) {
			var item = grpNotes.members[0];
			grpNotes.remove(item, true);
			item.destroy();
		}
		shaderArray = [];
		//readded
		var indexTarget = EKUtil.noteAnimIndex[currentMania-1];
		var animations:Array<String> = EKUtil.colArray;
		for (i in 0...currentMania) {
			var animIndex = indexTarget[i % indexTarget.length];
			for (j in 0...3) {
				var optionText:Alphabet = new Alphabet(posX + (225 * j) + 250, yPos + 45, Std.string(ClientPrefs.arrowHSV[currentMania-1][i][j]), true);
				optionText.distancePerItem.y = 165;
				optionText.distancePerItem.x = 0;
				optionText.isMenuItem = true;
				optionText.targetY = i - curSelected;
				optionText.snapToPosition();
				grpNumbers.add(optionText);
			}

			var note:ScrollableSprite = new ScrollableSprite(posX, yPos-5, 0, 165);
			note.frames = Paths.getSparrowAtlas(ClientPrefs.dflnoteskin);
			note.animation.addByPrefix('idle', animations[animIndex] + '0');
			note.animation.play('idle');
			note.antialiasing = ClientPrefs.globalAntialiasing;
			note.updateHitbox();
			note.targetY = i - curSelected;
			note.snapToPosition();
			grpNotes.add(note);

			var newShader:ColorSwap = new ColorSwap();
			note.shader = newShader.shader;
			newShader.hue = ClientPrefs.arrowHSV[currentMania-1][i][0] / 360;
			newShader.saturation = ClientPrefs.arrowHSV[currentMania-1][i][1] / 100;
			newShader.brightness = ClientPrefs.arrowHSV[currentMania-1][i][2] / 100;
			shaderArray.push(newShader);
		}
		changeSelection();
	}
}