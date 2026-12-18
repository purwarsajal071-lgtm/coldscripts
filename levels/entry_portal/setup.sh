#!/bin/bash
BASE="/home/entry_portal"
ART="/opt/entry_portal_art"

mkdir -p "$ART"
cp /tmp/levels/entry_portal/story.txt "$BASE/story.txt"

# --- Room Entry ASCII Banners (kept outside player folders) ---
cat << 'EOT' > "$ART/cave.txt"
                                  ::.           %%\                   
                            ../%%%% . .::-:. .:./%\%%                 
                        :. /%%/%%%%%%%::::-:.  .--+%\\\               
                      //%%%/%%/***+\%\%%%.     . \\*=%\\              
                     ///%%%/*+*###%+**%%%\%%%%%\  \\+*\\\             
                ./%%%//*=#+#`-`###%%`=+**\+%%%%\\ .\%\*\\\            
          .:....//%%%/##*%%%\=/%%%##`-/##\-#****\` .\\%\#\%%\         
         .:.:..://+**#*#*#%%%#  %%  \%%%%\%/##**`\\ .- \\+%%\\        
        ... :::`/+++**###  %%%%%%%%%%%%%%% % ##*+\\\.  `\*+*``        
        :...::./+++++*#%%%%%% %%%%%%%%%%%#%%%%%#*++\\` .``**``        
        .. :-://+*++*#%%%%%%%%%%%%%%%%%%%%%%%%%%#**#`` .``+*``        
        .  .::===++**# %%%%%%%%%%    %% %%%%%%%%#*#*`` .``**``        
        .  -..\=-=+*# %%%%%%%%%     %#      %%%%`+**\\ .`\\#*``       
          :::.`=+-`#%%%%###%        %      %%%%%`+***\\\.%\\*\\       
       .: ..://+*-/#%%%%%%%%%                %%%%+%+#\\`   \\+\\\     
      ::....//+=*+##%#%%%%%%                 %%%%%%%*#//   ``++\\\    
      \-.::-/====+#%%%%%%%#%                 %#####%+//.  ///***\\\   
       :-..-=+++=/#%%%#%%%%%                 %##*#*%```...+\\*#+*``   
     /::...:--+*#*%%%%##%%                   %%****%`` .-:%%\\+**``   
     :-:..:----\*#%%%%#%%%                  %%%#*%*%``:-...//+=+*``   
   ..:::-::----=\\#%*%#%#%%                 %%%%#%#///:..../+++=+``   
  //:==-::--=-=--`##*#%%%#%%%%%%%%%%%%%%%%%%%% %###//.-....-:==+**\\  
 ///==---------%%=*###%%%#%%%%%%%%%%%%%%%%%%%#####``=:-:%%%%%=++**\\  
 //=+=-------%%%%#*#######%%%%%%%%%%%%%%%%%%%%%%*#``:::/%%##*=-=+#``` 
://*\\%%%%%%%##%%%%%%%++++++%%%%%%%%%%%%%%%%%%%\\#+-%%%/*#=-=*%%#**\\ 
:\%%#%%%%%##%*-::::-:=+++=+%%--:%%:::::::::::---%%=###**%#*%*######``+
 %%%\%%%%%+=+++%%%+++*##--::.:-.......::::::::::::-\%===***#####%%%// 
    %%%%%%%%%%%%%%%%%%%-----+*+=%%%%%......:::-------=%%%%%%%%%%/%%%  
         %%%%%%%%%%%%%%%%%%%%%%%%+++=====----=%%%%%%%%%%%%%%%%%%/     
                      %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%                 
EOT

cat << 'EOT' > "$ART/camp.txt"
                                                    %\                
                                                   /%\\               
                                                  //%\\\              
                                                 ///*#\\`             
                                                ///#***`\\            
                      %%%%%%%%% :::::  %%%      //**+++\%\\           
                     ./+%%%%%%%::::....:+=: %% ``\##%%%##\\\          
                   /=..:=*+-----:...........=- .-``##**##//`.         
                 //%%%%%%:+*=---::............:+ //******` /          
                ///%%%%%%%#*\\-=-:-=-:::::--:....\\****#\%%\%%        
              ////%###%%%%%##\\=-=-...........:--:\\\##%%%#`*+:       
             ////%###%#%%%%####\\=:--......:--:...:-\\\%%%``//        
           ////%###%#%%%%%%%%*###%%---:::::.......---\\\%%%\\%%%      
          ///#%*+*#+*###%%%%%%*#*##\\-:::.........:=---\%%%%/#*=      
        ////%/%=#*/-`#*#*##%%%%+*+*%*\\-:.:-......:-=+----:/%%%%      
       ///#%/=-#*/-``*######%%%%+==\#%\\=+-.......:-:==.:--%%\        
      ///#//--/*/::`#*####**##%%**-=\*#\--------::::::=.:-=/%\\       
     .``#//--`#/-:`/**#####*###%`=+-=++#\\-------:::-:=..///#`\:      
    ::`++---`#//-:``#*#####**##%`=+--=+\#*+===---------.//*##\\\:     
   : //*=--:`#/:::``###*****###%``+--=-=+#++---------::/+*+#+**\\-    
  - /*-+-=:````::-/*###*###%%%%%%`--=:-++++=+++=---::%+**+#*+++*\\\   
 . /=---=+:```--==*#####%%%%% %%//--:-==-=*-=----::/*+*++**+==+++\\\: 
./*-+==----``\%%==+##%%       ///---=-----+#-+:--+++*++++++==++**%%\\:
 /-----%%%%/`%%###***#*#%%%%%%//-==-------=*+-=-==*+===++=+%%%+*#%%\\ 
-/*%%%%##****%+====+++*#***+=------------=+=*+=%%%%%%%==+*/%%%%%%%%%/=
+%%%%%%%%%%%%%+++**###*******+++====++======+++##%%%%##*#*%%%%%%%%%%% 
 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%****++++++**#%#####%%%%%%%%%%%%%      
                %%%%%%%%%%%%%%%%%%%%%%%%%+***%%%%%%%%%%%%%%           
                                 %%%%%%%%%%%%%%%%%%%%                 
                                         %%%%%%%%                     
EOT

cat << 'EOT' > "$ART/boat.txt"
             /
            /
    .------/------------------------.
     \    /   ____         ____    /
  ~ ~ \__/___/____\_______/____\__/ ~ ~
   ~~~~  \______________________/  ~~~~
       ~~~     ~~~~     ~~~~     ~~~
           ~~~      ~~~      ~~~
EOT

chown -R root:entry_portal "$ART"
chmod 750 "$ART"
chmod 640 "$ART"/*.txt

# --- Shell Hooks: Story, dotglob, masked ls(), and smart cd() banners ---
cat << 'EOT' >> "$BASE/.bashrc"
cat ~/story.txt
shopt -s dotglob

unalias ls 2>/dev/null
ls() {
    if [ -t 1 ]; then
        command ls -C --color=always -w "${COLUMNS:-80}" "$@" | sed 's/\.\*hollow_tree/.hollow_tree/g'
    else
        command ls "$@" | sed 's/\.\*hollow_tree/.hollow_tree/g'
    fi
    return "${PIPESTATUS[0]}"
}

cd() {
    local prev="$PWD"
    builtin cd "$@" || return
    case "$PWD" in
        "$HOME/1_hillside_cave")
            if [[ "$prev" != "$PWD" && "$prev" != "$PWD/"* ]]; then
                cat /opt/entry_portal_art/cave.txt
            fi
            ;;
        "$HOME/2_abandoned_tourist_camps")
            if [[ "$prev" != "$PWD" && "$prev" != "$PWD/"* ]]; then
                cat /opt/entry_portal_art/camp.txt
            fi
            ;;
        "$HOME/3_riverside_boat")
            if [[ "$prev" != "$PWD" && "$prev" != "$PWD/"* ]]; then
                cat /opt/entry_portal_art/boat.txt
            fi
            ;;
    esac
    return 0
}
EOT

# --- Create 6 Ordered Directories ---
mkdir -p "$BASE/1_hillside_cave/.smaller_hidden_cave" \
         "$BASE/2_abandoned_tourist_camps/camp1" \
         "$BASE/2_abandoned_tourist_camps/camp2" \
         "$BASE/2_abandoned_tourist_camps/camp3" \
         "$BASE/2_abandoned_tourist_camps/camp4" \
         "$BASE/3_riverside_boat" \
         "$BASE/4_trees" \
         "$BASE/5_abandoned_watch_tower" \
         "$BASE/6_unfinished_mine"

# =============================================================
# 1. HILLSIDE CAVE
# =============================================================
cat << 'EOT' > "$BASE/1_hillside_cave/animal_skeletons.txt"
Near the damp back slope of the cave sits a shallow mound of bleached bones—
deer ribs, the narrow skull of a hare, and fragments too splintered to name.
Nothing looks freshly killed. Fine frost coats the hollow eye sockets, and
the cold air drifting out smells faintly of wet iron and old mud.
EOT

cat << 'EOT' > "$BASE/1_hillside_cave/big_rock.txt"
A broad slab of granite slick with condensation. Over the years, hikers and
locals have scratched names deep into its soft moss-rimmed surface:

    Rohan <3 Sneha
    A.K. + M.R.  -- 2019
    Kabir was here!!
    V.S. 2021
    S + T  forever

Lower down, half-buried in dirt and gouged far more violently than the rest,
is a single shaky line:

    don't answer the voice in the trees
EOT

cat << 'EOT' > "$BASE/1_hillside_cave/.smaller_hidden_cave/bats.txt"
    /\                 /\
   / \'._   (\_/)   _.'/ \
  /_.''._'--('.')--'_.''._\
  | \_ / `;=/ " \=;` \ _/ |
   \/ `\__|`\___/`|__/` \/
    `      \(/\vert{}\)/       `
            " ` "
                      /\     /\
                     / \'-.-'/ \
                    /   'o o'   \
                   /  /  \_/  \  \
                   \_/         \_/

The moment your torch cuts into the narrow gap behind the boulder,
leathery wings snap open overhead and circle in panicked silence.
EOT

cat << 'EOT' > "$BASE/1_hillside_cave/.smaller_hidden_cave/jacobs_cap.txt"
Half-tucked into a damp crevice beneath the roosting bats lies a dark navy
woolen cap, stiff with dried moss. You turn it over with cold fingers and
spot faded ink stitched inside the rim: "J.R."

Jacob's cap. He wasn't just near these coordinates—he ducked inside here.
EOT

# =============================================================
# 2. ABANDONED TOURIST CAMPS
# =============================================================
cat << 'EOT' > "$BASE/2_abandoned_tourist_camps/campfire.txt"
=.                             :--.                                  .
.                              :=====:                                
.                               =**+===-.                             
.                               -+***+===-                            
.                               -+**+=++===.                          
.                               -+**-::=++==:                         
.                         .:.  .=**+-..:=++==.                        
.                        .==+-.=*#*-:...:=++==                        
.                     -: :**++*##*-...  .:+*++: -=:                   
.                   :--=.-******+-...   .:=#*+-:===-.                 
.                  -=++=:=**+==+-..      .=##*=+*#+=-                 
.                .-=+**++=**=:::..       :=##*+*##*++:                
.                -++******#*-:...       :=*#***#*==+=-.               
                .=+*+=-+****=:.        .:=+****=-:-===:               
                :++*+:.:=+*+=:.        .:-++=-:...:===:               
               .-=+++:...-=++-.       ...:::..   .:===-               
               .-==++-.  ..:--:.    .....        .:===:               
                :=====..     .... .....         ..-=-=:               
                .=====-.        ......          .---=-.               
                 .=====-.         ..          ..:--==:      ..        
                ..:=+===-:.       ..         .:---=++=====++=:....:.  
    ....:=++++++++++**+==--:.. ..:---.    ..:---=+******++++=:::::::: 
  :.::::::=++++++++******+==++++*####*+-:---==+*******+****+=-::::::-.
::::::::::-+******###******+**###*******+++***####***++++++++-::::::-:
:-::::::::=+****+**###**+**********++++++++===+++*******#****+-:::::- 
:-:::::::-=+-::::-+****++++*****++********++++++++++++++++++=====-:.  
:.--::::-+=-:::::::-++++++***++++++++++++++******###****++-:::::.     
.  :----=+-::::::::-==::::=+*****************************=-::::::.    
         ..::::::::--=:::::=+++++++++++*****************+=-:::::-.    
          .::::::::-==:::::=*********************#*******=-::::::     
           :::::::-+*=-:::-+*#############******+==++***#*+=--:.      
-           .:::::.   .:-=+****++===---::...                          

A ring of soot-blackened stones cradling pale grey ash and half-burnt pine
logs. No heat remains, though a rusted marshmallow skewer still lies angled
beside the embers.
EOT

# --- camp1 ---
cat << 'EOT' > "$BASE/2_abandoned_tourist_camps/camp1/lantern.txt"
                               %%%-:%%%                               
                           %%%.*%/..+#=.%%\                           
                         //+%+.%%/  %%%:*%\%\                         
                        //#/%%          %%\#\\                        
                       //*//              \\%\                        
                       `%//      %%%%      \`\`                       
                      //*`      //%%\\      `%`                       
                      `/``   %%%/`%%`\%%%   `*`                       
                      `%`/  //%%%++++%%%\\  ``\`                      
                     /`%`   ``%%%%%%%%%%``  \`%`                      
                     //`\%%%//*++++++++#\\%%%`#\\                     
                    //#`+%%%%%%%%%%%%%%%%%%%%++`\\                    
                   `/-=-:/%%%%%%%%%%%%%%%%%%\:*:\\                    
                   `\=#*/%%/==+=:.::/%    \\%%%\*``                   
                   `\-`` %/%`%%%%%%%\%%%%\:\%%%///                    
                    ::`/%`/\\%%%%%%%/%\**//\`%%`/.                    
                     ``%%`` \%%%%%%%%%\%%` ``%%``                     
                     ``%%` /#`        `=%#\ `%%``                     
                    ```%`` /.`        .: `% ``%``                     
                    ```%``+==.           +=+``%```                    
                    ``%%`.+/%+   //%\   =%\+ `%%``                    
           /%%%\    ``%%` *`  ..///\\\..  `+ `%%``        %\          
           `/%\\\  ```%%` + #` `/%%\%\`   /+ ``%```    %%%%\          
           ``#/%\\\```%`` \*.\\`\/``\/` %%*/ ``%```  ///%%%`          
           \\%\.+\\/`%%`` \\`%\%/+%%+\%%%`// ``%%`\%///%%-/`          
      /%%%% \`%\-*\/`%%`\%%///%%%%%%%%%%%\\%%/`%%\\%/+**.#// /%%      
      `/\\%%/\\**=*#\%%%\%%%/%%%%%%%%%%%%/*+/``%%/%*-*%-%``%%/%\`     
      \\#`-%%.`%+#+ \%%\%%%###*===%%%%%%%%::=:#%%/ -%%=%%\%%%/%//     
       \\%/**\%%%*//%%%\%%%%%%#%%%%%\ /%%%%%%%`/%%\\%=%%#%%++///      
        \\%%%`/\%/%%  ``%%%%%%%%%%%%\ /%%%%%%%``  \%%\%%%`%%```       
     /%%%/*%//=-. %\ .\\%%%%%%%%%%%%`%/%%%%%%%/`: .  `  //%%*\%%\     
 %%%%//%%%%+: %%%%%\%%%    .=+#%%%%%%%%%%*=. .=\\%%%%/%%%%%%%%%%\\%%% 
-+#%%\%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%\%/%+%%%%%%%%%%/%%*=:
 %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%`-\%%%%%%%%%%%%%%%%% 
             ....  %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%/%%%%/              
                               :--.  .:---%%%%%%%%%%..                

An old brass kerosene lantern. Its tank is still half-full, the wick cold
and slightly blackened at the tip.
EOT

cat << 'EOT' > "$BASE/2_abandoned_tourist_camps/camp1/group_photos.txt"
Three damp laminated photographs slipped from a broken zip-bag. Five smiling
friends pose around a pot of tea with backpacks stacked beside them. On the
back of the last photo, blue ink reads: "Autumn Trip - Day 1." There is no
Day 2 photo.
EOT

cat << 'EOT' > "$BASE/2_abandoned_tourist_camps/camp1/bedsheets.txt"
A heavy wool blanket and twin sleeping liners tangled halfway outside the
unzipped tent flap, soaked with morning dew. Whoever woke up inside this
tent didn't bother rolling anything back—they pushed straight out into the
dark.
EOT

# --- camp2 ---
cat << 'EOT' > "$BASE/2_abandoned_tourist_camps/camp2/lantern.txt"
A dented steel storm lantern tipped onto its side near the tent zipper. Its
glass chimney is split down the middle in a clean jagged line, scattering
tiny shards across the damp groundsheet.
EOT

cat << 'EOT' > "$BASE/2_abandoned_tourist_camps/camp2/speaker.txt"
           %     ..     %%  %%%%%%         %%    ..      %   %%%%%    
   /%%%%%%%%%%%%::::::%%%%%%%%%%%\\ %%%%%%%%%%%%::::::%%%%%%%%%%%\\   
   /%%%%%%=+=+=-:::::%/%%%%%%%%%*``//%%%%%%==+==:::::%%%%%%%%%%%*``   
  ``++++*+%%%++=+==+%//#*##***#**````*++*++%%%++=++=//%**###*****``   
  ``+++**#%%%%\=+==+=**#*##******````*++*+/%%%#\==+==*****##*****``   
  ``++++#% `-%%\+====****##*****+````*++*%% -*%\\==-=+*#*###*****``   
  ``++++*\%%#%%/`====****#******+````*+++\% #%%/`====**#*###+****``   
  ``+*+++\\%%%//+=-+=*#*##******+````*+*+\\%%%%/==-==+#**##*+*##*``   
  ``+++++=====+=+=-+=**###******+````*+++=++======-+=+#*###***##*``   
  ``++%%%%%%%%%%%====**####****#*````++*%%%%%%%%%\-==**####***##*``   
  ```/%%%%#***%%%\\=-**#*#****##*````//%%%##**%%%\\+=**#*###**###``   
  ``/%%%%###%%%%%%\\=**#*#****##*````/%%%####%%%#%\\=****##***###``   
  ```% %%##%%#   %%\=****#****##*````%%%###%%#%  %%\*+***###**###``   
  ```%%%%%%  %    %%#*********##*````%% %%%  %%   %%`+***##***##*``   
  ```%% %%%%%%   %%%********#*##*````%%%%%%%%\%    %#****##**###*``   
  ``\%%%%*+==\%  %%%********#*##*````%%%#**==\%  %%%*****###**##*``   
  ``+\ %%*#%%#%%%%%/=+********###````+%%%%*%%/%%%%%/=*****##**##*``   
  ``++*%%%%%%%%%%%/+++**#***#%%%%//``++*%%%%%%%%%%/==+****##*%%%%//   
  `\%%%%%%\%%#//%%===+**%%%%%%%%%/ \\%%%%%%%%%%/%+=+++***%%%%%%%%%    
   \%%%%%%%%%%%%%%%%%%%%%%%%%/      %%%%%%%%%%%%%%%%%%%%%%%%%%        
          %%%%%%%%%%%%%%%                  %%%%%%%%%%%%%%             

An expensive waterproof Bluetooth speaker, caked lightly in pine needles.
Beside it lies a tangle of earphones and an untouched wallet—whoever left
this camp didn't even care to grab their valuables.
EOT

cat << 'EOT' > "$BASE/2_abandoned_tourist_camps/camp2/note.txt"
If you're planning to pitch a tent here tonight, don't. Turn back before
the light drops.

Two of my friends stepped past the firelight for a short walk while the rest
of us were laughing and warming our hands. We heard them call out once—from
two opposite directions at the exact same moment—and then nothing. We searched
till sunrise until our torches died. Nobody came back.

Something is wrong with these woods. This place isn't empty.
EOT

# --- camp3 ---
cat << 'EOT' > "$BASE/2_abandoned_tourist_camps/camp3/cold_noodles.txt"
An aluminum camping pot resting upright in the grass, filled halfway with
pale, congealed noodles. Two steel spoons sit jammed inside the clump, left
mid-meal.
EOT

cat << 'EOT' > "$BASE/2_abandoned_tourist_camps/camp3/polaroid.txt"
A faded instant photograph caught under a tent peg. Flash illuminates the
empty camp clearing—except at the far dark margin between two spruce trunks,
where something tall and slightly blurred seems tilted sideways toward the lens.
EOT

cat << 'EOT' > "$BASE/2_abandoned_tourist_camps/camp3/torn_jacket.txt"
A bright red windbreaker snagged on low deadwood just outside the camp ring.
The fabric along the shoulder is torn cleanly inward, as if someone slipped
out of it to break free from a grip.
EOT

cat << 'EOT' > "$BASE/2_abandoned_tourist_camps/camp3/dead_flashlight.txt"
A heavy black aluminum torch with a cracked lens. Shaking it produces a dull
rattle of corroded AA batteries spilling faint chalky dust from the cap.
EOT

# --- camp4 ---
cat << 'EOT' > "$BASE/2_abandoned_tourist_camps/camp4/wrist_watch.txt"
A scratched canvas-strap wristwatch half-buried in pine needles. Its crystal
is fogged from the inside, and both hands sit frozen at 02:17.
EOT

cat << 'EOT' > "$BASE/2_abandoned_tourist_camps/camp4/rain_diary.txt"
A swollen pocket notebook whose ink bled through half the pages. The final
readable entry is scrawled crookedly near the spine:

"Third night. The wind stopped completely at midnight, yet something kept
walking in slow circles outside the canvas. It knew how to knock.

Stop trusting the clearing. You're only seeing what's in plain sight."
EOT

cat << 'EOT' > "$BASE/2_abandoned_tourist_camps/camp4/empty_thermos.txt"
A dented green thermos lying uncapped beside an enamel mug stained dark with
dried tea. A thin crust of frost clings to the metal rim.
EOT

cat << 'EOT' > "$BASE/2_abandoned_tourist_camps/camp4/mud_tracks.txt"
Deep boot prints pressed into the damp clay edge of the clearing. They march
straight away from the tents toward the dense grove—never turning, never
coming back.
EOT

# =============================================================
# 3. RIVERSIDE BOAT
# =============================================================
cat << 'EOT' > "$BASE/3_riverside_boat/food_supplies.txt"
A soaked cardboard crate lashed inside the bow: crushed soda crackers, three
unopened tins of baked beans, soggy protein bars, and two bottles of flat
electrolyte water stained brown by river silt.
EOT

cat << 'EOT' > "$BASE/3_riverside_boat/video_camera.txt"
A mud-streaked action camera clamped beneath the rear bench. Only 3% battery
remains, enough to replay the final 42-second clip:

  [REC 00:00] "Hey guys—welcome back to the solo vlogs. You dared me to
   row across this river, so here I am. Honestly, not much to lose since
   nobody's even home to notice if I vanish in the deep woods."
  [REC 00:18] (Heavy breathing; lens pans slowly across towering dark pines.)
  [REC 00:24] "Let me set the camera down and walk up the bank a bit. Not
   gonna lie, though... these trees feel weird. Too quiet. Like they're
   waiting."
  [REC 00:31] (Footsteps crunch away into fog. Wind cuts out abruptly.)
  [REC 00:39] (Slow dragging footsteps approach right behind the tripod.
   Clip cuts to static.)
EOT

cat << 'EOT' > "$BASE/3_riverside_boat/toolkit.txt"
A rusted red metal box clipped shut beside the oars:
- Adjustable iron wrench, stiff with orange rust
- Half-used roll of silver duct tape
- Coiled yellow nylon rope (damp and frayed at the knot)
- Pair of dull pliers and a chipped pocket knife
- A brass compass whose needle refuses to hold north—it drifts in slow,
  restless circles
EOT

cat << 'EOT' > "$BASE/3_riverside_boat/travellers_backpack.txt"
An olive-green trekking bag slung over the damp seat. Inside: spare wool
socks sealed in plastic, a dead power bank, a cracked smartphone permanently
reading "No Signal", a waterproof poncho torn along the cuff, and a folded
topographic map ripped clean through the exact stretch of woods ahead.
EOT

# =============================================================
# 4. TREES
# =============================================================
cat << 'EOT' > "$BASE/4_trees/scots_pine.txt"
A towering Scots pine with flaking reddish-orange bark along its upper trunk.
Its crooked crown shuts out almost every trace of daylight overhead.
EOT

cat << 'EOT' > "$BASE/4_trees/silver_birch.txt"
Thin, peeling white bark streaked with black horizontal scars that look
disconcertingly like narrow watching eyes in the dim haze.
EOT

cat << 'EOT' > "$BASE/4_trees/norway_spruce.txt"
Dense tiered branches sagging nearly to the damp loam beneath the weight of
moisture. Cold drops fall from the needles at slow, irregular intervals.
EOT

cat << 'EOT' > "$BASE/4_trees/rowan_tree.txt"
A gnarled mountain ash dotted with a few stubborn clusters of frost-bitten
red berries. Old Nordic lore called rowan a threshold tree—planted to guard
against things crossing over from the dark.
EOT

cat << 'EOT' > "$BASE/4_trees/bracken_fern.txt"
Waist-high clumps of rusted brown fern fronds curling inward with the cold.
A few stalks lie snapped flat, as if something heavy brushed through recently.
EOT

cat << 'EOT' > "$BASE/4_trees/juniper_shrub.txt"
Sprawling, tangled evergreen brush bristling with sharp needles and pale
blue-black berries. The air right beside it carries a sharp resinous bite.
EOT

cat << 'EOT' > "$BASE/4_trees/reindeer_moss.txt"
Crunchy, ghostly pale-grey lichen blanketing the roots and cold stones like
dry winter frost that never thawed.
EOT

cat << 'EOT' > "$BASE/4_trees/.*hollow_tree"
You push aside the brittle veil of moss clinging to a split ancient trunk.
Inside, the hollow isn't cramped like a tree cavity at all—it yawns wide
into pitch black, humming faintly with cold pressure against your eardrums.

Tightening the straps on your pack, you take one hesitant step over the
rotted root threshold.

There is no floor beneath your boot.

The ground vanishes instantly. Freezing wind rushes upward around your face
as the ring of bark above shrinks to a pinhole and snaps shut. You drop
through silent, breathless dark until your body slams hard into deep powder.

Blinking stinging snow from your eyes, you realize the forest is gone.
Above stretches a pale twilight sky; around you rolls an endless frozen
waste with no horizon in sight.

Next location: far_winter
Password:      v8K2qR9mX4pZ

(Enter with: su - far_winter)
EOT

# =============================================================
# 5. ABANDONED WATCH TOWER
# =============================================================
cat << 'EOT' > "$BASE/5_abandoned_watch_tower/rotten_food.txt"
The narrow wooden cabinet smells sour and stale. Inside sit swollen tins of
vegetable soup, a loaf bag reduced to dark green dust, yellowed tea sachets,
and a crushed cereal box chewed cleanly through one corner.
EOT

cat << 'EOT' > "$BASE/5_abandoned_watch_tower/tools.txt"
   .------.                         __   __
  /_______|                        |  \_/  |
     | |        _____               \     /
     | |       |  _  |___________    |   |
     | |       | |_| |___________|   |   |
     | |       |_____|\/\/\/\/\/\    |   |
     | |                             |   |
     |_|                            /     \
   Hammer             Saw          |__/-\__|
                                    Wrench

A cold workbench scattered with rusted maintenance tools left exactly where
the last lookout dropped them.
EOT

cat << 'EOT' > "$BASE/5_abandoned_watch_tower/blackboard.txt"
A cracked slate board nailed beside the crooked staircase. Half-wiped chalk
lines mark the old fire-watch shifts:

  06:00 - 14:00  |  Dev        [completed]
  14:00 - 22:00  |  Harsh      [completed]
  22:00 - 06:00  |  ---------  [SCRATCHED OUT]

At the bottom margin, pressed hard enough to snap the chalk:
"Stop counting the pines below at dusk. The number keeps changing."
EOT

cat << 'EOT' > "$BASE/5_abandoned_watch_tower/.note.txt"
We need to shut this post down and leave—now. Nobody on the crew gets a
right feeling up here anymore. Even with the stove roaring, the floorboards
feel ice-cold and you always sense someone standing just behind your blind
spot when you log the night watch.

Listen closely if you're still searching down there:
some places in these woods stay hidden from plain view—and even when you
reveal them, the name you see isn't their true name.
To open them, put a '*' before the name.
EOT

cat << 'EOT' > "$BASE/5_abandoned_watch_tower/binoculars.txt"
                                         -=---=-:                     
                                      =-::--%%**#\\\                  
                                 .--::::/%%%%##*=-=\%%       %   %%%\ 
                          %  .=-::::-==*#%%\%%#+%%%%%%\\  % ---%%%%%% 
                      %%/---::::.:*.:::%%%%%\%%%     \\\%=-::::%//*#%%
                   %%/=---:::::#%%:::::::=::%%%%%\\%%%/`-:::%/%%%%%%%%
               %%%/%%---:--:%%//%%\+=+%%%%:.......%%%%%:--%%%/#% %%%##
            %%/%%%=-*-=:::%%%%%/  `\:=#%%\\....:.:::---=+**%%%%%%%%###
          //%%%%*#\::::%%%%%%     %%%%+ %/`::.=:-:--==++**###%%%# #***
         ////%% %%+*%%%//%%%      % %# //%::::----=++**######*###   ++
         //  % %*#+-+#*%%%%        /%+//-:::---==/%*#%####*****## *//.
        ```  %  *##=-\**%%%       #==*\ .%::#-%%%#%%%%###*******+%%`/ 
        ``\  %  ###\\-+**      %*% %%%\%%%%%=+/#%%%####*******+++%//` 
         \\  %  %#%%\\=+*\    ##  % %%**+##*%#%%%###*********+++*%/.. 
         \\\  %  %%#%\\++`    *     %%#*==*#%#%%%%*+++******++++===-:.
          \\\\ #*  ## %#*#    #     %%%#\-=\#%*****++*********=====--:
           \\\%  #+*#%%%#%%   #      %%%#\==*#%#++*********#======--:.
          ...\\%%%  %%%#%%    #       % %\\=+*##%**%****##=======-:::.
         ...:::%%%%%%%%%%%%%%%%\\     %%  %#***#%*#%####=======--:::..
          ...:::::%%%%%%%%%%%%%\\\  %#  %#%%%%########=======--:::... 
           ..........:::::.....:\\\\  %#**%%#%%#%#%+=======--:::..... 
               ................:::\%%%   %%%%##%/========--::......   
                        .......:::::::+#%%%%#+=+======--:::.....      

Heavy brass field binoculars bolted to a rusted windowsill mount. They are
frozen hard on one fixed bearing—staring straight down into the dense stand
of trees.
EOT

cat << 'EOT' > "$BASE/5_abandoned_watch_tower/frozen_compass.txt"
      .-----------.
    .'      N      '.
   /     ^\          \
  |        \          |
  |  W      o      E  |
  |                   |
   \                 /
    '.      S      .'
      '-----------'

A rusted field compass left cracked on the window ledge beside the binoculars.
No matter how sharply you tap the casing or turn the dial, the needle refuses
to swing—it sits frozen hard, pointing straight back down toward the dense
stand of trees.
EOT

cat << 'EOT' > "$BASE/5_abandoned_watch_tower/documents.txt"
A damp manila folder swollen by leaking roof rain:
- Forestry survey memo citing erratic magnetic needle swing across sector 4
- Weather log recording sudden 11°C temperature drops over a single clear hour
- Three handwritten transfer requests submitted by consecutive night wardens
  during the same autumn month, each citing "unexplained acoustic pressure"
EOT

# =============================================================
# 6. UNFINISHED MINE
# =============================================================
cat << 'EOT' > "$BASE/6_unfinished_mine/pneumatic_drill.txt"
A heavy iron pneumatic jackhammer slumped across rotting oak planks. Its
thick rubber air hoses lie split open down the sides, leaking brittle dark
crumbs whenever nudged.
EOT

cat << 'EOT' > "$BASE/6_unfinished_mine/derailed_ore_cart.txt"
A riveted steel ore hopper tilted half off a warped stretch of temporary
rails. Inside lies a shallow crust of wet grey shale and frozen rainwater.
EOT

cat << 'EOT' > "$BASE/6_unfinished_mine/cable_winch.txt"
A seized hand-crank steel winch bolted onto a half-poured concrete block.
Frayed braided wire spools awkwardly off the rusted drum, disappearing a
few feet into loose gravel and collapsed timber beams.
EOT

cat << 'EOT' > "$BASE/6_unfinished_mine/note.txt"
-------------------------------------------------------------------
OFFICIAL FORESTRY SITE NOTICE — PROJECT SUSPENDED
-------------------------------------------------------------------
This place's mine could not be built as forest officers recommended
strictly against it in this area.

Addendum: Survey crew reported persistent ground vibration at shallow
depth and total loss of compass reliability inside the eastern cut.
All heavy equipment is to remain unmoved until further review.
-------------------------------------------------------------------
EOT

cat << 'EOT' > "$BASE/6_unfinished_mine/worker_note.txt"
A torn scrap of graph paper pinned beside the forestry notice, smudged
with coal dust and shaky pencil:

"Foreman says pack the tools and don't look back. Half the crew keeps
walking right past things that are already here—like the rocks play
tricks on your eyes. Some things aren't in plain view. Look closer
before you decide a place is empty."
EOT

# --- Ownership & Permissions ---
chown -R root:entry_portal "$BASE/story.txt" \
                           "$BASE/1_hillside_cave" \
                           "$BASE/2_abandoned_tourist_camps" \
                           "$BASE/3_riverside_boat" \
                           "$BASE/4_trees" \
                           "$BASE/5_abandoned_watch_tower" \
                           "$BASE/6_unfinished_mine"

chmod 640 "$BASE/story.txt"
for d in 1_hillside_cave 2_abandoned_tourist_camps 3_riverside_boat 4_trees 5_abandoned_watch_tower 6_unfinished_mine; do
    find "$BASE/$d" -type d -exec chmod 750 {} +
    find "$BASE/$d" -type f -exec chmod 640 {} +
done
