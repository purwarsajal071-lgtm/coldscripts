#!/bin/bash
BASE="/home/jacob_room"

cp /tmp/levels/jacob_room/story.txt "$BASE/story.txt"
echo 'cat ~/story.txt' >> "$BASE/.bashrc"

mkdir -p "$BASE/jacobs_pinboard" \
         "$BASE/jacobs_table" \
         "$BASE/jacobs_bed/mattress" \
         "$BASE/jacobs_drawer/mystery_book"

# --- 1. Jacob's Pinboard ---
cat << 'EOT' > "$BASE/jacobs_pinboard/todo_list.txt"
JACOB'S TO-DO LIST:
[x] Return Elder Edda commentary to the university library
[x] Cross-check 10th-century fjord coordinates from the archive scroll
[ ] Buy fresh coffee beans and milk
[ ] Call Mike once he gets back from his tour
EOT

cat << 'EOT' > "$BASE/jacobs_pinboard/nordic_alphabet.txt"
YOUNGER FUTHARK TO ENGLISH REFERENCE:
  ᚠ = F    ᚢ = U    ᚦ = TH   ᚬ = O    ᚱ = R    ᚴ = K
  ᚼ = H    ᚾ = N    ᛁ = I    ᛅ = A    ᛋ = S    ᛏ = T
  ᛒ = B    ᛘ = M    ᛚ = L    ᛦ = R
EOT

cat << 'EOT' > "$BASE/jacobs_pinboard/family_photo.txt"
A family picture of Jacob.
EOT

# --- 2. Jacob's Table ---
cat << 'EOT' > "$BASE/jacobs_table/coffee_mug.txt"
A ceramic mug stained with a ring of dried black coffee at the bottom.
It looks like it has been sitting here for weeks.
EOT

cat << 'EOT' > "$BASE/jacobs_table/notebook.txt"
An empty notebook. All the pages are completely blank.
EOT

cat << 'EOT' > "$BASE/jacobs_table/note.txt"
I found it mike ! the portal!
EOT

cat << 'EOT' > "$BASE/jacobs_table/anime_figurine.txt"
A figurine of Tomioka Giyu.
EOT

# --- 3. Jacob's Bed & Mattress ---
cat << 'EOT' > "$BASE/jacobs_bed/pillow.txt"
A soft white pillow, still dented in the middle as if someone got up in a hurry.
EOT

cat << 'EOT' > "$BASE/jacobs_bed/bedsheets.txt"
A cotton bedsheet patterned with alternating red and blue stripes, rumpled along one edge.
EOT

cat << 'EOT' > "$BASE/jacobs_bed/mattress/purse.txt"
Jacob's worn brown leather purse tucked under the mattress. Inside are a few receipts and $30 in cash.
EOT

cat << 'EOT' > "$BASE/jacobs_bed/mattress/documents.txt"
A folder containing Jacob's university scholar ID, passport, and birth certificate—none of which he took with him.
EOT

cat << 'EOT' > "$BASE/jacobs_bed/mattress/sophie_photo.txt"
A small printed photograph of Sophie, Jacob's crush from the linguistics department, smiling beside a library bookshelf.
EOT

# --- 4. Jacob's Drawer & Mystery Book ---
cat << 'EOT' > "$BASE/jacobs_drawer/geometry_box.txt"
A metal geometry box containing a steel compass, a 15cm plastic ruler, a transparent protractor, a divider, a half-used pencil, and a worn eraser.
EOT

cat << 'EOT' > "$BASE/jacobs_drawer/charger.txt"
Jacob's white wall adapter and braided USB cable, coiled loosely beside the drawer edge.
EOT

cat << 'EOT' > "$BASE/jacobs_drawer/rubiks_cube.txt"
A classic 3x3 Rubik's cube with two layers solved and the bottom layer still scrambled.
EOT

cat << 'EOT' > "$BASE/jacobs_drawer/sticky_notes.txt"
A half-used pack of yellow sticky notes with faint pencil impressions on the top sheet.
EOT

cat << 'EOT' > "$BASE/jacobs_drawer/mystery_book/nordic_keychain.txt"
An old tarnished iron keychain shaped like a Nordic runic amulet:

              .---.
             /  _  \
            |  (_)  |
             \     /
              '---'
                |
                |
              .-'-.
             /  |  \
            /  /|\  \
           |  / | \  |
           |  \ | /  |
            \  \|/  /
             \  |  /
              '-.-'
                V
EOT

cat << 'EOT' > "$BASE/jacobs_drawer/mystery_book/note.txt"
Hey Mike! I found the coordinates to that portal that we were searching for. It's real and i know it...
Lets call it - 'entry_portal'
Coordinates- bifrost_8492
EOT

# --- Permissions ---
chown -R root:jacob_room "$BASE/story.txt" \
                         "$BASE/jacobs_pinboard" \
                         "$BASE/jacobs_table" \
                         "$BASE/jacobs_bed" \
                         "$BASE/jacobs_drawer"

chmod 640 "$BASE/story.txt"
find "$BASE" -maxdepth 3 -type d ! -path "$BASE" -exec chmod 750 {} +
find "$BASE" -maxdepth 3 -type f -name "*.txt" -exec chmod 640 {} +
