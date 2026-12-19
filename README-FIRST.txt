EASY GITHUB UPLOAD (no folders needed)

1. On github.com click "New repository", give it any name, leave everything else empty, click Create.
2. On the new repo page click "uploading an existing file".
3. Drag in these 3 files together: game.tar.gz, main.c, shell.lua. Click "Commit changes".
4. Click "Add file" > "Create new file". In the name box type exactly:
       .github/workflows/build.yaml
   (typing the slashes makes the folders for you).
5. Open build.yaml from this zip in Notepad, copy everything, paste it into the big
   box on GitHub, click "Commit changes".
6. Open the "Actions" tab. If the build did not start, pick "Build Balatro DS" > "Run workflow".
7. When it shows a green tick, open it and download "Balatro-DS" at the bottom.
