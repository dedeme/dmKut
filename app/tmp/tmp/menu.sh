PAR=$1
cd /home/deme/tmp/tmp

E="W1tdLHsicnEiOiJpbml0In1dCg==";
# 'case' to direct access to programs.
case $PAR in
  program1)
    echo "Fake entry"
    echo -e "\nPulse enter para continuar"
    read
    E="Fake"
    ;;
  *)
    ;;
esac

R=0;
while [ $R -ge 0 ]; do
  clear

  if [ $R -eq 0 ]; then
    kut main 0 $E
  elif [ $R -eq 1 ]; then
    Ps=`echo $E | base64 -d`
    set -- $Ps
    CM=`echo $1 | base64 -d`
    PT=`echo $2 | base64 -d`
    RQ=`echo $3 | base64 -d`
    kut main 0 `echo "[$PT, {\"rq\":\"$RQ\"}]" | base64 -w 0`

    EXT=`bash -c "$CM"`
    E=`echo "[$PT, {\"rq\":\"$RQ\",\"ext\":\"$EXT\"}]" | base64 -w 0`
  fi

  Rs=`kut main 1 $E`
  set -- $Rs
  R=$1
  E=$2
  if [ ${#R} -gt 2  ]; then
    echo -e "$Rs"
    break;
  fi

  if [ $R -lt 0 ]; then
    clear
  fi
done
