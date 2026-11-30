# Auto-File-Sorter

This is a smart file organizer that automatically sorts an organizes files in a selected folder. It will identify the files and move them into categorized folders. 

## The Problem
My downloads folder is always cluttered with documents, images, and files that are hard to find. It would be useful to have some tool that can  automatically sort those files into organized folders based on what type of file it is, and what dated it was created. This would reduce the amount of time I spend manually organizing the files and make the process more efficient.

## How it works
![System diagram](docs/CS193Flowchart.png)

## Tech Stack
- **Language:** Bash 
- **Libraries:** None
- **External tools:** VS Code, Terminal

## Eisenhower Matrix
![System diagram](docs/EisenhowerMatrix193.png)

## Tech Stack

- **Language:** Bash (tested on macOS with zsh)
- **Libraries:** None
- **External tools:** Git, Terminal, VS Code
- **Data storage:** None. The script reads each file's name and last-modified date from the file system and moves files into folders.

## Setup and Usage

**Requirements:** a Mac (the script uses the macOS version of `stat`) and Git. Nothing else needs to be installed.

1. Clone the repo and go into it:
   ```bash
   git clone https://github.com/nythespy/Auto-File-Sorter.git
   cd Auto-File-Sorter
   ```
2. Make the script executable (one time):
   ```bash
   chmod +x sorter.sh
   ```
3. Create a practice folder with sample files:
   ```bash
   mkdir ~/Desktop/test
   cd ~/Desktop/test
   touch photo.jpg PHOTO2.JPG notes.txt resume.pdf song.mp3 archive.zip mystery
   touch -t 202503150000 notes.txt
   cd -
   ```
4. Preview what the script would do (changes nothing):
   ```bash
   ./sorter.sh ~/Desktop/test --dry-run
   ```
5. Run it for real:
   ```bash
   ./sorter.sh ~/Desktop/test
   ```
6. Check the result:
   ```bash
   ls -R ~/Desktop/test
   ```

**Usage:** `./sorter.sh [folder] [--dry-run]`. With no folder, it sorts `~/Downloads`. THERE IS NO UNDO, so use `--dry-run` first.

### Example

Input (practice folder before sorting):

```
archive.zip  mystery  notes.txt  photo.jpg  PHOTO2.JPG  resume.pdf  song.mp3
```

Output of the real run:

```
Moved: archive.zip -> Archives/2026-11/
Moved: mystery -> Other/2026-11/
Moved: notes.txt -> Documents/2025-03/
Moved: photo.jpg -> Images/2026-11/
Moved: PHOTO2.JPG -> Images/2026-11/
Moved: resume.pdf -> Documents/2026-11/
Moved: song.mp3 -> Audio/2026-11/
```

If a file with the same name already exists in the destination, the script prints `Skipped:` and leaves the file in place.

## Roadmap

- [x] Plan the project (problem statement, flowchart, Eisenhower matrix)
- [x] Script skeleton that lists files in a folder
- [x] Extension detection and category mapping
- [x] Month-based destination preview
- [x] Real file moving and `--dry-run` mode
- [x] Fix misleading "Moved" message when a duplicate already exists
- [x] Test on sample files (uppercase extension, no extension, different dates)
- [x] Write README

## Demo
https://drive.google.com/file/d/1kxEjsM_MOhCmiUkRWKtyfestVRIb1-lq/view?usp=sharing

## Author

Anaya Singh, [GitHub Link:](https://github.com/nythespy)
