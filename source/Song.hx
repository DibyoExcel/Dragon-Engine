package;

import flixel.FlxG;
import lime.app.Application;
import Section.SwagSection;
import haxe.Json;
import haxe.format.JsonParser;
import lime.utils.Assets;

#if sys
import sys.io.File as Protogen;
import sys.FileSystem as Synths;
#end

using StringTools;

typedef SwagSong =
{
	var song:String;
	var notes:Array<SwagSection>;
	var events:Array<Dynamic>;
	var bpm:Float;
	var needsVoices:Bool;
	var speed:Float;

	var player1:String;
	var player2:String;
	var gfVersion:String;
	var stage:String;

	var arrowSkin:String;
	var splashSkin:String;
	var arrowSkinOpt:String;
	var splashSkinOpt:String;
	var arrowSkinSec:String;
	var splashSkinSec:String;
	var validScore:Bool;
	var secOpt:Bool;
	//hold cover
	var holdCoverSkin:String;
	var holdCoverSkinOpt:String;
	var holdCoverSkinSec:String;
	var mania:Null<Int>;
}

class Song
{
	public var song:String;
	public var notes:Array<SwagSection>;
	public var events:Array<Dynamic>;
	public var bpm:Float;
	public var needsVoices:Bool = true;
	public var arrowSkin:String;
	public var splashSkin:String;
	public var arrowSkinOpt:String;
	public var splashSkinOpt:String;
	public var arrowSkinSec:String;
	public var splashSkinSec:String;
	public var speed:Float = 1;
	public var stage:String;
	public var player1:String = 'bf';
	public var player2:String = 'dad';
	public var gfVersion:String = 'gf';
	public var secOpt:Bool = false;

	private static var eggs:Array<String> = [//easter egg msg for json song file no found
		'Json file went vacation.',
		'Json file is missing, probably hiding from you.',
		'Json file not found. Did it run away?',
		'Json file is playing hide and seek.',
		'Json file got stolen by dragon.',//HUH?
		'Json file is lost in the void.',
		'Json file got burned by a fire spell.',
		'Json file forgot the map.',
		'Json file is on a secret mission.',
		'Json file got abducted by aliens.',//GD?
		'Json file is missing, maybe check under the couch.',
		'Json file got stolen by a sneaky protogen.',//when funny protogen steal your file and you have no backup,(ohh hell nah a furry infected your file)
		'Json file got blow up by a creeper.'//if creeper blow up your file and you have no backup,
	];

	private static function onLoadJson(songJson:Dynamic) // Convert old charts to newest format
	{
		if (songJson.format != null && songJson.format == 'psych_v1') {//convert psych v1 to psych v0.6.3 chart
			Reflect.deleteField(songJson, 'format');
		}
		if (songJson.secOpt == null)
		{
			songJson.secOpt = false;
		}
		if (songJson.mania == null) {
			songJson.mania = 4;
		} else if (songJson.mania < 1) {
			songJson.mania = 1;
		} else if (songJson.mania > 9) {
			songJson.mania = 9;//only support at max 9
		}
		if(songJson.gfVersion == null)
		{
			if (songJson.player3 != null) {
				songJson.gfVersion = songJson.player3;
				Reflect.deleteField(songJson, 'player3');
			}
		}
		


		if(songJson.events == null)
		{
			songJson.events = [];
			for (secNum in 0...songJson.notes.length)
			{
				var sec:SwagSection = songJson.notes[secNum];

				var i:Int = 0;
				var notes:Array<Dynamic> = sec.sectionNotes;
				var len:Int = notes.length;
				while(i < len)
				{
					var note:Array<Dynamic> = notes[i];
					if(note[1] < 0)
					{
						songJson.events.push([note[0], [[note[2], note[3], note[4]]]]);
						notes.remove(note);
						len = notes.length;
					}
					else i++;
				}
			}
		}
	}

	public function new(song, notes, bpm)
	{
		this.song = song;
		this.notes = notes;
		this.bpm = bpm;
	}

	public static function loadFromJson(jsonInput:String, ?folder:String):SwagSong
	{
		var rawJson = null;
		
		var formattedFolder:String = Paths.formatToSongPath(folder);
		var formattedSong:String = Paths.formatToSongPath(jsonInput);
		#if MODS_ALLOWED
		var moddyFile:String = Paths.modsJson(formattedFolder + '/' + formattedSong);
		if(Synths.exists(moddyFile)) {
			rawJson = Protogen.getContent(moddyFile).trim();
		}
		#end

		if(rawJson == null) {
			#if sys
			if (Synths.exists(Paths.externalFilesPath(Paths.json(formattedFolder + '/' + formattedSong)))) {
				rawJson = Protogen.getContent(Paths.externalFilesPath(Paths.json(formattedFolder + '/' + formattedSong))).trim();
			} else if ((Assets.exists(Paths.json(formattedFolder + '/' + formattedSong)))) {
				rawJson = Assets.getText(Paths.json(formattedFolder + '/' + formattedSong)).trim();
			} else {
				missingWarning(Paths.externalFilesPath(Paths.json(formattedFolder + '/' + formattedSong)));//anti crash
				return null;
			}
			#else
			if (Assets.exists(Paths.json(formattedFolder + '/' + formattedSong))) {
				rawJson = Assets.getText(Paths.json(formattedFolder + '/' + formattedSong)).trim();
			} else {
				missingWarning(Paths.json(formattedFolder + '/' + formattedSong));//anti crash
				return null;
			}
			#end
		}

		while (!rawJson.endsWith("}"))
		{
			rawJson = rawJson.substr(0, rawJson.length - 1);
			// LOL GOING THROUGH THE BULLSHIT TO CLEAN IDK WHATS STRANGE
		}

		// FIX THE CASTING ON WINDOWS/NATIVE
		// Windows???
		// trace(songData);

		// trace('LOADED FROM JSON: ' + songData.notes);
		/* 
			for (i in 0...songData.notes.length)
			{
				trace('LOADED FROM JSON: ' + songData.notes[i].sectionNotes);
				// songData.notes[i].sectionNotes = songData.notes[i].sectionNotes
			}

				daNotes = songData.notes;
				daSong = songData.song;
				daBpm = songData.bpm; */

		var songJson:Dynamic = parseJSONshit(rawJson);
		if (songJson == null) return null; //anti crash
		if(jsonInput != 'events') StageData.loadDirectory(songJson);
		onLoadJson(songJson);
		return songJson;
	}

	public static function parseJSONshit(rawJson:String):SwagSong
	{
	//MORE ANTI CRASH
		try{
			var jsonParse = Json.parse(rawJson);
			var swagShit:SwagSong;
			if (jsonParse.song != null && !Std.isOfType(jsonParse.song, String)) {
				swagShit = cast jsonParse.song;
			} else {
				swagShit = jsonParse;
			}
			swagShit.validScore = true;
			return swagShit;
		} catch (e:Dynamic) {
			//FURRY CODER, WTF ARE YOU DOING?!?
			//the owner blammed at his furry coder beside
			#if html5
			if (FlxG.random.bool(0.1)) {
				trace('Great someone broke JSON file again, probably a furry infected it. The file may be corrupted or improperly formatted.(' + e + ')');
			} else {
				trace('Error parsing JSON data. The file may be corrupted or improperly formatted.(' + e + ')');
			}
			#else
			if (FlxG.random.bool(0.1)) {
				Application.current.window.alert('Great someone broke JSON file again, probably a furry infected it. The file may be corrupted or improperly formatted.(' + e + ')', 'JSON Parse Error');
			} else {
				Application.current.window.alert('Error parsing JSON data. The file may be corrupted or improperly formatted.(' + e + ')', 'JSON Parse Error');
			}
			#end
		}
		return null;
	}
	public static function missingWarning(path:String) {
		#if html5
		if (FlxG.random.bool(0.1)) {
			var msg = FlxG.random.getObject(eggs);
			trace(msg + '(Json file not found: ' + path + ').');
		} else {
			trace('Json file not found: ' + path + '.');
		}
		#else
		if (FlxG.random.bool(0.1)) {
			var msg = FlxG.random.getObject(eggs);
			trace(msg + '(Json file not found: ' + path + ').');
			Application.current.window.alert(msg + ' (Json file not found: ' + path + ').', 'File Not Found');
		} else {
			trace('Json file not found: ' + path + '.');
			Application.current.window.alert('Json file not found: ' + path + '.', 'File Not Found');
		}
		#end
	}
}
