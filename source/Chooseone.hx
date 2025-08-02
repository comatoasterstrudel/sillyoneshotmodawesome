package;

#if desktop
import Discord.DiscordClient;
#end
import editors.MasterEditorMenu;
import flixel.FlxCamera;
import flixel.FlxObject;
import flixel.FlxSprite;
import flixel.addons.display.FlxBackdrop;
import flixel.addons.transition.FlxTransitionableState;
import flixel.effects.FlxFlicker;
import flixel.group.FlxGroup.FlxTypedGroup;
import flixel.input.keyboard.FlxKey;
import flixel.text.FlxText;
import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;
import flixel.util.FlxColor;
import haxescript.Hscript;
import lime.app.Application;
import flixel.util.FlxTimer;

/**
* choose one
*/
class Chooseone extends MusicBeatState
{
    var bg:FlxSprite;

    var coma:FlxSprite;
    var chip:FlxSprite;

	override function create()
	{
        FlxG.mouse.visible = true;

		#if desktop
		DiscordClient.changePresence("choose one.", null);
		#end
		
        FlxG.sound.playMusic(Paths.music('staticscreen'), 3);

		bg = new FlxSprite().loadGraphic(Paths.image('CHOOSEONE/select_bg'));
        bg.setGraphicSize(Std.int(FlxG.width));
		bg.scrollFactor.set(0, 0);
		bg.screenCenter();
		add(bg);

        coma = new FlxSprite().loadGraphic(Paths.image('CHOOSEONE/coma_siluetuh'));
		coma.scrollFactor.set(0, 0);
		coma.setPosition(0, FlxG.height - coma.height);
		add(coma);
        
        chip = new FlxSprite().loadGraphic(Paths.image('CHOOSEONE/chip_siluetuh'));
		chip.scrollFactor.set(0, 0);
		chip.setPosition(FlxG.width - chip.width, FlxG.height - chip.height);
		add(chip);

		super.create();
	}

	var selectedSomethin:Bool = false;

	override function update(elapsed:Float)
	{
        if(!selectedSomethin){
            if (FlxG.mouse.pressed && FlxG.mouse.overlaps(coma)) {
                chooseone('coma');
            }
            else if (FlxG.mouse.pressed && FlxG.mouse.overlaps(chip)) {
                chooseone('chip');
            }
        }

		super.update(elapsed);
	}

    function chooseone(type:String):Void{
        selectedSomethin = true;

        FlxG.sound.music.volume = 0;

        FlxG.camera.flash(FlxColor.WHITE, 1);
        FlxG.sound.play(Paths.sound('confirmMenu'));

        FlxG.mouse.visible = false;

        switch(type){
            case 'coma':
                coma.loadGraphic(Paths.image('CHOOSEONE/coma_glow'));
                coma.setPosition(0, FlxG.height - coma.height);

                PlayState.SONG = Song.loadFromJson('sillysong-coma', 'sillysong');
            case 'chip':
                chip.loadGraphic(Paths.image('CHOOSEONE/chip_glow'));
                chip.setPosition(FlxG.width - chip.width, FlxG.height - chip.height);

                PlayState.SONG = Song.loadFromJson('sillysong-chip', 'sillysong');
        }

        new FlxTimer().start(2, function(tmr:FlxTimer)
        {
            LoadingState.globeTrans = false;
            LoadingState.loadAndSwitchState(new PlayState());
        });
    }
}