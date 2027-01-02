package;

import flixel.graphics.FlxGraphic;
import openfl.display.BitmapData;
import flixel.FlxG;
import openfl.utils.Assets;
import lime.utils.Assets as LimeAssets;
import lime.utils.AssetLibrary;
import lime.utils.AssetManifest;
import flixel.system.FlxSound;
#if sys
import sys.io.File;
import sys.FileSystem;
#else
import openfl.utils.Assets;
#end
import flixel.FlxSprite;
import flixel.FlxG;
import flixel.input.keyboard.FlxKey;
import flixel.input.gamepad.FlxGamepadInputID;
import dge.backend.CacheTools;

using StringTools;

enum Align {
	TOP_LEFT;
	TOP_RIGHT;
	TOP_MIDDLE;
	MIDDLE_LEFT;
	CENTER;
	MIDDLE_RIGHT;
	BOTTOM_LEFT;
	BOTTOM_MIDDLE;
	BOTTOM_RIGHT;
}

class CoolUtil
{
	public static var defaultDifficulties:Array<String> = [
		'Easy',
		'Normal',
		'Hard'
	];
	public static var defaultDifficulty:String = 'Normal'; //The chart that has no suffix and starting difficulty on Freeplay/Story Mode

	public static var difficulties:Array<String> = [];

	inline public static function quantize(f:Float, snap:Float){
		// changed so this actually works lol
		var m:Float = Math.fround(f * snap);
		trace(snap);
		return (m / snap);
	}
	
	public static function getDifficultyFilePath(num:Null<Int> = null)
	{
		if(num == null) num = PlayState.storyDifficulty;

		var fileSuffix:String = difficulties[num];
		if(fileSuffix != defaultDifficulty)
		{
			fileSuffix = '-' + fileSuffix;
		}
		else
		{
			fileSuffix = '';
		}
		return Paths.formatToSongPath(fileSuffix);
	}

	public static function difficultyString():String
	{
		return difficulties[PlayState.storyDifficulty].toUpperCase();
	}

	inline public static function boundTo(value:Float, min:Float, max:Float):Float {
		return Math.max(min, Math.min(max, value));
	}

	public static function keyTOVariable(src:String, map:Map<String, String>):String
		{
			var str = src;
			for (keys in map.keys()) {
				str = str.replace('{' + keys + '}', map.get(keys));
			}
			return str;
		}

	public static function coolTextFile(path:String, ?isGameAssets:Bool = false):Array<String>
	{
		var daList:Array<String> = [];
		#if sys
		if(FileSystem.exists(path) && !isGameAssets) {
			daList = File.getContent(path).trim().split('\n');
		} else {
			if(Assets.exists(path)) daList = Assets.getText(path).trim().split('\n');
		}
		#else
		if(Assets.exists(path)) daList = Assets.getText(path).trim().split('\n');
		#end

		for (i in 0...daList.length)
		{
			daList[i] = daList[i].trim();
		}

		return daList;
	}
	public static function listFromString(string:String):Array<String>
	{
		var daList:Array<String> = [];
		daList = string.trim().split('\n');

		for (i in 0...daList.length)
		{
			daList[i] = daList[i].trim();
		}

		return daList;
	}
	public static function dominantColor(sprite:flixel.FlxSprite):Int{
		var countByColor:Map<Int, Int> = [];
		for(col in 0...sprite.frameWidth){
			for(row in 0...sprite.frameHeight){
			  var colorOfThisPixel:Int = sprite.pixels.getPixel32(col, row);
			  if(colorOfThisPixel != 0){
				  if(countByColor.exists(colorOfThisPixel)){
				    countByColor[colorOfThisPixel] =  countByColor[colorOfThisPixel] + 1;
				  }else if(countByColor[colorOfThisPixel] != 13520687 - (2*13520687)){
					 countByColor[colorOfThisPixel] = 1;
				  }
			  }
			}
		 }
		var maxCount = 0;
		var maxKey:Int = 0;//after the loop this will store the max color
		countByColor[flixel.util.FlxColor.BLACK] = 0;
			for(key in countByColor.keys()){
			if(countByColor[key] >= maxCount){
				maxCount = countByColor[key];
				maxKey = key;
			}
		}
		return maxKey;
	}

	public static function dominantColorArray(arraySprite:Array<FlxSprite>):Int{
		var countByColor:Map<Int, Int> = [];
		for(spr in arraySprite){
			for(col in 0...spr.frameWidth){
				for(row in 0...spr.frameHeight){
				  var colorOfThisPixel:Int = spr.pixels.getPixel32(col, row);
				  if(colorOfThisPixel != 0){
					  if(countByColor.exists(colorOfThisPixel)){
					    countByColor[colorOfThisPixel] =  countByColor[colorOfThisPixel] + 1;
					  }else if(countByColor[colorOfThisPixel] != 13520687 - (2*13520687)){
						 countByColor[colorOfThisPixel] = 1;
					  }
				  }
				}
			 }
		}
		var maxCount = 0;
		var maxKey:Int = 0;//after the loop this will store the max color
		countByColor[flixel.util.FlxColor.BLACK] = 0;
			for(key in countByColor.keys()){
			if(countByColor[key] >= maxCount){
				maxCount = countByColor[key];
				maxKey = key;
			}
		}
		return maxKey;
	}

	public static function numberArray(max:Int, ?min = 0):Array<Int>
	{
		var dumbArray:Array<Int> = [];
		for (i in min...max)
		{
			dumbArray.push(i);
		}
		return dumbArray;
	}

	//uhhhh does this even work at all? i'm starting to doubt
	public static function precacheSound(sound:String, ?library:String = null):Void {
		Paths.sound(sound, library);
	}

	public static function precacheMusic(sound:String, ?library:String = null):Void {
		Paths.music(sound, library);
	}

	public static function browserLoad(site:String) {
		#if linux
		Sys.command('/usr/bin/xdg-open', [site]);
		#else
		FlxG.openURL(site);
		#end
	}
	public static function averageColor(sprite:flixel.FlxSprite):Int {
		if (sprite == null) {
			return 0;
		}
		var totalR = 0;
		var totalG = 0;
		var totalB = 0;
		var widthPixel = sprite.frameWidth;
		var heightPixel = sprite.frameHeight;
		var totalPixel = widthPixel * heightPixel;

		for (x in 0...widthPixel) {
			for (y in 0...heightPixel) {
				var color = sprite.pixels.getPixel32(x, y);
				
				var red = (color >> 16) & 0xFF;
				var green = (color >> 8) & 0xFF;
				var blue = color & 0xFF;
				
				totalR += red;
				totalG += green;
				totalB += blue;
			}
		}
		var avgRed = totalR / totalPixel;
		var avgBlue = totalB / totalPixel;
		var avgGreen = totalG / totalPixel;
		return (Std.int(avgRed) << 16) | (Std.int(avgGreen) << 8) | Std.int(avgBlue);
	}

	public static function averageColorArray(arraySprite:Array<FlxSprite>):Int {
		if (arraySprite == null || arraySprite.length == 0) {
			return 0;
		}
		var totalR = 0;
		var totalG = 0;
		var totalB = 0;
		var totalPixel = 0;

		for (spr in arraySprite) {
			var widthPixel = spr.frameWidth;
			var heightPixel = spr.frameHeight;
			totalPixel += widthPixel * heightPixel;

			for (x in 0...widthPixel) {
				for (y in 0...heightPixel) {
					var color = spr.pixels.getPixel32(x, y);
					
					var red = (color >> 16) & 0xFF;
					var green = (color >> 8) & 0xFF;
					var blue = color & 0xFF;
					
					totalR += red;
					totalG += green;
					totalB += blue;
				}
			}
		}
		var avgRed = totalR / totalPixel;
		var avgBlue = totalB / totalPixel;
		var avgGreen = totalG / totalPixel;
		return (Std.int(avgRed) << 16) | (Std.int(avgGreen) << 8) | Std.int(avgBlue);
	}

	public static function fitBackground(spr:FlxSprite, center:Bool = true, fill:Bool = true) {
		if (spr != null) {
			var scaleX = FlxG.width / spr.width;
			var scaleY = FlxG.height / spr.height;
			if (fill) {
				var biggestScale = Math.max(scaleX, scaleY);
				spr.scale.set(biggestScale, biggestScale);
			} else {
				var smallestScale = Math.min(scaleX, scaleY);
				spr.scale.set(smallestScale, smallestScale);
			}
			spr.updateHitbox();
			if (center) {
				spr.screenCenter();
			}
		}
	}
	public inline static function getXFrom1280P():Float {
		return (FlxG.width-1280)/2;
	}
	
	public static function makeCheckerboardGraphic(width:Int = 100, height:Int = 100, size:Int = 50, color1:Int = 0x000000, color2:Int = 0xff0000):FlxGraphic
	{
		//lol error texture got cached
		if (!CacheTools.errorTex.exists(width + 'x' + height + 'x' + size + 'x' + color1 + 'x' + color2)) {
			var bitmapData:BitmapData = new BitmapData(width, height, false);
			for (y in 0...height)
			{
				for (x in 0...width)
				{
					var isColor1:Bool = (Std.int(x / size) + Std.int(y / size)) % 2 == 0;
					bitmapData.setPixel(x, y, if (isColor1) color1 else color2);
				}
			}
			CacheTools.errorTex.set(width + 'x' + height + 'x' + size + 'x' + color1 + 'x' + color2, FlxGraphic.fromBitmapData(bitmapData));
		}
		return CacheTools.errorTex.get(width + 'x' + height + 'x' + size + 'x' + color1 + 'x' + color2);
	}

	public static function hexStringToColor(hex:String = 'FFFFFF'):Int {
		if (hex.startsWith('#')) {
			hex = hex.substr(1);
		}
		var regex = ~/^[0-9A-Fa-f]{6}$/;
		if (!regex.match(hex)) {
			hex = 'FFFFFF';
		}
		return Std.parseInt('0xFF' + hex);
	}

	public static function colorToGrayscale(color:Int):Int {
		var r:Int = (color >> 16) & 0xFF;
		var g:Int = (color >> 8) & 0xFF;
		var b:Int = color & 0xFF;
		var gray:Int = Std.int(0.2126 * r + 0.7152 * g + 0.0722 * b);
		return (gray << 16) | (gray << 8) | gray;
	}

	public static function addSpecialAnimation(sprite:FlxSprite, anim:String, xmlName:String, defaultXmlName:String, loop:Bool = true, framerate:Int = 24):Bool {
		if (sprite != null && sprite.animation != null && anim.length > 0 && xmlName.length > 0 && defaultXmlName.length > 0) {
			sprite.animation.addByPrefix(anim, xmlName, framerate, loop);
			if (xmlName != defaultXmlName && !sprite.animation.exists(anim)) {
				sprite.animation.addByPrefix(anim, defaultXmlName, framerate, loop);
			}
		}
		return sprite.animation.exists(anim);
	}

	public static function alignItem(key:FlxSprite, obj:FlxSprite, alignType:Align = CENTER) {
		if (key != null && obj != null) {
			switch(alignType) {
				case TOP_LEFT:
					obj.x = key.x;
					obj.y = key.y;
				case TOP_MIDDLE:
					obj.x = (key.x+(key.width/2))-(obj.width/2);
					obj.y = key.y;	
				case TOP_RIGHT:
					obj.x = (key.x+key.width)-obj.width;
					obj.y = key.y;
				case MIDDLE_LEFT:
					obj.x = key.x;
					obj.y = (key.y+(key.height/2))-(obj.height/2);
				case MIDDLE_RIGHT:
					obj.x = (key.x+key.width)-obj.width;
					obj.y = (key.y+(key.height/2))-(obj.height/2);
				case BOTTOM_LEFT:
					obj.x = key.x;
					obj.y = (key.y+key.height)-obj.height;
				case BOTTOM_MIDDLE:
					obj.x = (key.x+(key.width/2))-(obj.width/2);
					obj.y = (key.y+key.height)-obj.height;
				case BOTTOM_RIGHT:
					obj.x = (key.x+key.width)-obj.width;
					obj.y = (key.y+key.height)-obj.height;
				default:
					obj.x = (key.x+(key.width/2))-(obj.width/2);
					obj.y = (key.y+(key.height/2))-(obj.height/2);
			}
		}
	}
	public static function arrayFallback<T>(arr:Array<T>, backupArr:Array<T>):Array<T> {
		var newArray:Array<T> = [];
		for (i in 0...backupArr.length) {
			if (arr != null && i < arr.length && arr[i] != null) {
				newArray.push(arr[i]);
			} else {
				newArray.push(backupArr[i]);
			}
		}
		return newArray;
	}

	public static function stringToFlxKey(key:String):FlxKey {
		var keyEnum:FlxKey = FlxKey.fromString(key.toUpperCase());
		return keyEnum;
	}
	public static function stringToGamepadInputId(key:String):FlxGamepadInputID {
		var inputIdEnum:FlxGamepadInputID = FlxGamepadInputID.fromString(key.toUpperCase());
		return inputIdEnum;
	}
	public static function clone2DArray(src:Null<Array<Null<Array<String>>>>):Array<Array<String>> {
		var out:Array<Array<String>> = [];
		if (src == null) return out;
	
		for (row in src) {
			out.push(row == null ? [] : row.copy());
		}
		return out;
	}
}
