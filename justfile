today:=`date +"%d"`
current_year:=`date +"%Y"`

run day=today:
    @gleam run -m day{{day}} input/{{current_year}}/{{day}}/input.txt

new day=today:
    cp template.gleam src/day{{day}}.gleam
    mkdir -p input/{{current_year}}/{{day}}
    touch input/{{current_year}}/{{day}}/example.txt
    touch input/{{current_year}}/{{day}}/input.txt
