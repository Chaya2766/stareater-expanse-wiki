if [ "$#" -ne 1 ]; then
echo 'usage is like this: bash render_image.sh [filename].scad'
echo 'inclide the .scad extension in the filename, if you want to render a "droid.scad", type the whole file name, not just droid'
echo 'you also need to have both openscad and webp installed, if not then run "sudo apt install webp openscad"'
exit 1
fi
openscad $1 -o ${1/.scad/.png} --colorscheme=Starnight --viewall --imgsize=1000,1000 --view=axes,scales
cwebp -lossless ${1/.scad/.png} -o ${1/.scad/.webp}
rm ${1/.scad/.png}
