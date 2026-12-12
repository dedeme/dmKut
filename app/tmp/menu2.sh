clear

E=0;
while [ $E -eq 0 ]; do
  echo "MENU 2"
  echo

  PS3="> "
  select option in  unaCosa Terminar ; do
      case $option in
        unaCosa)
          echo "Una cosa"
          echo -e "\nPulse enter para continuar"
          read
          clear
          break
          ;;
        Terminar)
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
