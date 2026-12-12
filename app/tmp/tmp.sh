clear
E=0;
while [ $E -eq 0 ]; do
  echo MENU 1
  echo

  Options=(
    a b
    pass
    cat
    "Menú 2"
    End)

  PS3="> "

  select option in  "${Options[@]}" ; do
      echo "Selected option: $option"
      echo "Selected number: $REPLY"
      case $option in
        a|b)
          echo "En a o b"
          ;;
        pass)
          bash pass.sh
          break
          ;;
        cat)
          clear
          cat tmp.sh
          echo -e "\nPulse enter para continuar"
          read
          clear
          break
          ;;
        "Menú 2")
          bash menu2.sh
          break
          ;;
        End)
          E=1
          break
          ;;
        *)
          echo -e "$REPLY\nOpción inválida"
          read
          clear
          break
          ;;
      esac
  done

done
clear
