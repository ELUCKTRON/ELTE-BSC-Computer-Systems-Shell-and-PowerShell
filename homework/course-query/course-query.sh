#!/bin/sh

if [ $# -eq 0 ]
then
    echo choose your program
    echo "-list teachername"
    echo "-student studentname"
    echo "-max"
    echo "-exit"

    read var
    command=$( echo $var | cut -f1 -d" " )

    name=$(echo $var | cut -f2- -d' ' )

    case $command in
        "-list") echo Searching Courses Belonging To $name
            cat teams.dat | grep "$name" | cut -f1 -d','
        ;;
        "-student") echo Searching list of instructors $name has
            teamcodes=$(echo `cat students.dat | grep "$name" | cut -f2- -d','`)
            echo "teams codes : " "$teamcodes"

            counter=$( echo $teamcodes | tr -cd ',' | wc -c)
            realcounter=$(expr $counter + 1)
            echo "Number of courses : " "$realcounter"

            for x in `seq 1 $realcounter`
            do
                search=$( echo $teamcodes| cut -f"$x" -d',')
                var=$(cat teams.dat | grep "$search" | rev | cut -f 1 -d',' | rev | sort -u)

                if [ -z "$var" ]
                then
                    echo "teachers for the "$x" course is : there is no teacher "
                else
                    echo "teachers for the "$x" course is : $var "
                fi
            done
        ;;
        "-max")
            maxnumber=0
            maxteacher=""

            while read -r line
            do
                counter=$( echo $line | tr -cd ',' | wc -c)
                realcounter=$(expr $counter - 1 )

                if [ $maxnumber -lt $realcounter ]
                then
                    maxnumber=$realcounter
                    maxteacher=$( echo $line | rev | cut -d',' -f 1 | rev  )
                fi
            done < "teams.dat"
            echo " max number of courses is $maxnumber and belongs to $maxteacher "
        ;;
        "-exit")
            echo " Have A GREAT DAY  BYE "
            exit
        ;;
        *)
            echo "wrong input"
        ;;
    esac
else
    command=$1
    name=$(echo "$2" "$3")
    case $command in
        "-list") echo Searching Courses Belonging To $name
            cat teams.dat | grep "$name" | cut -f1 -d','
        ;;
        "-student") echo Searching list of instructors $name has
            teamcodes=$(echo `cat students.dat | grep "$name" | cut -f2- -d','`)
            echo "teams codes : " "$teamcodes"

            counter=$( echo $teamcodes | tr -cd ',' | wc -c)
            realcounter=$(expr $counter + 1)
            echo "Number of courses : " "$realcounter"

            for x in `seq 1 $realcounter`
            do
                search=$( echo $teamcodes| cut -f"$x" -d',')

                var=$(cat teams.dat | grep "$search" | rev | cut -f1 -d',' | rev | sort -u)

                if [ -z "$var" ]
                then
                    echo "teachers for the "$x" course is : there is no teacher "
                else
                    echo "teachers for the "$x" course is : $var "
                fi
            done
        ;;
        "-max")
            maxnumber=0
            maxteacher=""

            while read -r line
            do
                counter=$( echo $line | tr -cd ',' | wc -c)
                realcounter=$(expr $counter - 1 )

                if [ $maxnumber -lt $realcounter ]
                then
                    maxnumber=$realcounter
                    maxteacher=$( echo $line | rev | cut -d',' -f 1 | rev  )
                fi
            done < "teams.dat"
            echo " max number of courses is $maxnumber and belongs to $maxteacher "
        ;;
        "-exit")
            echo " Have A GREAT DAY  BYE "
            exit
        ;;
        *)
            echo "wrong input"
        ;;
    esac
fi
