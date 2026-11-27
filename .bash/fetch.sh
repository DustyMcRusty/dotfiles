FETCH_PROG=fastfetch

RET_LOGO="amiga"
MOD_LOGO="vanilla2"
DEF_LOGO="armbian2"

RET_ARGS="-s Title:OS:CPU:Memory:Disk:Colors \
		-l $RET_LOGO"

MOD_ARGS="-l $MOD_LOGO \
		--logo-color-1 yellow"

DEF_ARGS="-l $DEF_LOGO --logo-color-1 yellow" 

case $TERM in
	*xterm*)
		echo
		$FETCH_PROG $RET_ARGS
		echo
		;;
	alacritty | foot | kitty | ghostty | rio)
		echo
		$FETCH_PROG $MOD_ARGS
		echo
		;;
	*)
		clear
		echo
		$FETCH_PROG $DEF_ARGS
		echo
		;;
	esac

