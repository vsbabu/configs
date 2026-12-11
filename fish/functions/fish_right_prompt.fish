function fish_right_prompt
    # only show if the command took more than 1 second (1000ms)
    if test $CMD_DURATION -gt 1000
        set -l secs (math -s1 "($CMD_DURATION / 1000) % 60")
        set -l mins (math "floor($CMD_DURATION / 60000) % 60")
        set -l hours (math "floor($CMD_DURATION / 3600000)")

        if test $hours -gt 0
          set_color brred
        else if test $mins -gt 10
          set_color bryellow
        else if test $mins -gt 1
          set_color brblue
        else
          set_color brblack
        end
        printf "⏲ %02d:%02d:%02.1f " $hours $mins $secs
        set_color normal
    end
end
